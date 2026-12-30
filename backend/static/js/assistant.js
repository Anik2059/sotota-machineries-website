(() => {
  'use strict';
  const root = document.getElementById('sotota-ai');
  if (!root) return;
  const panel = document.getElementById('sotota-ai-panel');
  const launch = document.getElementById('sotota-ai-launch');
  const close = document.getElementById('sotota-ai-close');
  const messages = document.getElementById('sotota-ai-messages');
  const chatForm = document.getElementById('sotota-ai-chat-form');
  const chatInput = document.getElementById('sotota-ai-input');
  const leadToggle = document.getElementById('sotota-ai-lead-toggle');
  const leadForm = document.getElementById('sotota-ai-lead-form');
  const shareCheckbox = document.getElementById('sotota-ai-share-transcript');
  const csrf = document.querySelector('meta[name="csrf-token"]')?.content || '';
  const storageKey = 'sotota-ai-session-v1';
  let state = {conversationKey: '', messages: [], history: [], consent: false};
  let busy = false;
  let cooldownUntil = 0;
  let cooldownTimer = null;
  const sendButton = chatForm.querySelector('button[type="submit"]');

  const newKey = () => {
    if (window.crypto?.randomUUID) return window.crypto.randomUUID().replaceAll('-', '_');
    return `sotota_${Date.now()}_${Math.random().toString(36).slice(2, 14)}`;
  };
  const persist = () => {
    state.consent = Boolean(shareCheckbox?.checked);
    try { sessionStorage.setItem(storageKey, JSON.stringify(state)); } catch (_) { /* storage may be disabled */ }
  };
  const appendMessage = (text, role = 'assistant', sources = [], shouldPersist = true) => {
    const node = document.createElement('div');
    node.className = `sotota-ai-message ${role === 'user' ? 'user' : 'bot'}`;
    node.textContent = text;
    (Array.isArray(sources) ? sources : []).forEach((source) => {
      if (!source || typeof source.url !== 'string' || !source.url.startsWith('https://')) return;
      const link = document.createElement('a'); link.href = source.url; link.target = '_blank';
      link.rel = 'noopener noreferrer'; link.textContent = `Reference: ${String(source.title || 'Manufacturer source').slice(0, 120)}`;
      node.appendChild(link);
    });
    messages.appendChild(node); messages.scrollTop = messages.scrollHeight;
    if (shouldPersist) {
      state.messages.push({role: role === 'user' ? 'user' : 'assistant', content: String(text).slice(0, 700)});
      state.messages = state.messages.slice(-40); persist();
    }
    return node;
  };
  const restore = () => {
    try {
      const saved = JSON.parse(sessionStorage.getItem(storageKey) || 'null');
      if (saved && Array.isArray(saved.messages)) {
        state = {...state, ...saved};
        state.messages.slice(-40).forEach(item => {
          if (item && ['user', 'assistant'].includes(item.role) && typeof item.content === 'string') appendMessage(item.content, item.role, [], false);
        });
        if (shareCheckbox) shareCheckbox.checked = Boolean(state.consent);
        if (Array.isArray(state.history)) state.history = state.history.slice(-8);
        return state.messages.length > 0;
      }
    } catch (_) { /* discard invalid browser state */ }
    state.conversationKey = newKey();
    return false;
  };
  const saveTranscript = (final = false) => {
    if (!state.consent || !state.messages.some(item => item.role === 'user')) return Promise.resolve(false);
    const payload = {
      conversation_key: state.conversationKey || (state.conversationKey = newKey()),
      consent: true, language: document.documentElement.lang || 'en',
      page_path: `${location.pathname}${location.search}`.slice(0, 500),
      messages: state.messages.slice(-40).map(item => ({role: item.role, content: String(item.content || '').slice(0, 700)})),
    };
    persist();
    return fetch('/api/assistant/transcript', {
      method: 'POST', credentials: 'same-origin', keepalive: true,
      headers: {'Content-Type': 'application/json', 'X-CSRFToken': csrf},
      body: JSON.stringify(payload),
    }).then(response => response.ok).catch(() => false);
  };
  const clearSession = () => {
    try { sessionStorage.removeItem(storageKey); } catch (_) { /* ignore */ }
    if (shareCheckbox) shareCheckbox.checked = false;
    state = {conversationKey: newKey(), messages: [], history: [], consent: false};
    messages.innerHTML = '';
    appendMessage(document.documentElement.lang === 'bn'
      ? 'আসসালামু আলাইকুম! যন্ত্রপাতি, পাম্প, মোটর বা ডেলিভারি সম্পর্কে জিজ্ঞাসা করুন।'
      : 'Assalamu Alaikum! Ask me about machinery, pumps, motors or delivery.', 'assistant', [], false);
    // Do not recreate the sessionStorage record after an explicit close.
    try { sessionStorage.removeItem(storageKey); } catch (_) { /* ignore */ }
  };
  const togglePanel = (open) => { panel.hidden = !open; launch.setAttribute('aria-expanded', String(open)); if (open) chatInput.focus(); };
  launch.addEventListener('click', () => togglePanel(panel.hidden));
  close.addEventListener('click', async () => {
    const hasCustomerMessages = state.messages.some(item => item.role === 'user');
    if (shareCheckbox?.checked && hasCustomerMessages) {
      close.disabled = true;
      const saved = await saveTranscript(true);
      close.disabled = false;
      if (!saved) {
        appendMessage(document.documentElement.lang === 'bn'
          ? 'চ্যাটটি দোকানের টিমে পাঠানো যায়নি। আবার চেষ্টা করুন, অথবা শেয়ার বন্ধ করে চ্যাট বন্ধ করুন।'
          : 'We could not send the chat to the shop team. Please try again, or uncheck sharing and close the chat without sending it.');
        return;
      }
    }
    clearSession();
    togglePanel(false);
  });
  shareCheckbox?.addEventListener('change', persist);
  leadToggle.addEventListener('click', () => { leadForm.hidden = !leadForm.hidden; if (!leadForm.hidden) leadForm.querySelector('input[name="customer_name"]').focus(); });
  const restored = restore();
  if (!restored && root.dataset.enabled !== 'true') appendMessage('The AI provider is not currently available. Please use Send Query or call/WhatsApp +880 1921-515615. / এআই সেবা এই মুহূর্তে পাওয়া যাচ্ছে না।', 'assistant');

  chatForm.addEventListener('submit', async (event) => {
    event.preventDefault();
    const message = chatInput.value.trim();
    if (!message || busy) return;
    if (Date.now() < cooldownUntil) {
      appendMessage(document.documentElement.lang === 'bn'
        ? `অনুগ্রহ করে আরও ${Math.ceil((cooldownUntil - Date.now()) / 1000)} সেকেন্ড অপেক্ষা করুন।`
        : `Please wait ${Math.ceil((cooldownUntil - Date.now()) / 1000)} more seconds before trying again.`);
      return;
    }
    appendMessage(message, 'user'); chatInput.value = ''; busy = true; if (sendButton) sendButton.disabled = true;
    const pending = appendMessage(document.documentElement.lang === 'bn' ? 'আপনার প্রশ্নটি বুঝে নিচ্ছি…' : 'Checking the product details…');
    // Keep pending text out of the saved transcript.
    state.messages.pop(); persist();
    try {
      const controller = new AbortController();
      const timeoutId = setTimeout(() => controller.abort(), 21000);
      let response;
      try {
        response = await fetch('/api/assistant/chat', {
          method: 'POST', headers: {'Content-Type': 'application/json', 'X-CSRFToken': csrf},
          credentials: 'same-origin', signal: controller.signal,
          body: JSON.stringify({message, history: state.history.slice(-6), language: document.documentElement.lang || 'en'}),
        });
      } finally { clearTimeout(timeoutId); }
      const data = await response.json().catch(() => ({})); pending.remove();
      if (!response.ok) {
        const failure = new Error(data.error || 'The assistant is temporarily unavailable.');
        failure.reason = data.reason || 'service_unavailable'; failure.status = response.status;
        failure.retryAfterSeconds = Number(response.headers.get('Retry-After') || data.retry_after_seconds || 30);
        throw failure;
      }
      appendMessage(data.reply, 'assistant', data.sources || []);
      state.history.push({role: 'user', content: message}, {role: 'assistant', content: data.reply});
      state.history = state.history.slice(-8); persist();
    } catch (error) {
      pending.remove(); const isBangla = document.documentElement.lang === 'bn'; let text;
      if (error.name === 'AbortError' || error.reason === 'timeout') {
        text = isBangla ? 'উত্তর দিতে বেশি সময় লাগছে। ছোট প্রশ্ন করুন অথবা +880 1921-515615 নম্বরে যোগাযোগ করুন।' : 'The response took too long. Please try a shorter question or contact +880 1921-515615.';
      } else if (error.reason === 'ai_billing' || error.reason === 'ai_quota') {
        text = isBangla ? 'এআই সেবার বিলিং/ক্রেডিট সীমা শেষ হয়েছে। পণ্যের তথ্যের জন্য +880 1921-515615 নম্বরে কল/WhatsApp করুন অথবা Send Query পাঠান।' : 'The AI service is temporarily paused because its API billing or credit balance needs attention. For product help, call/WhatsApp +880 1921-515615 or use Send Query.';
      } else if (error.reason === 'rate_limited' || error.status === 429) {
        const wait = Math.max(5, Math.min(300, error.retryAfterSeconds || 30)); cooldownUntil = Date.now() + wait * 1000;
        text = isBangla ? `অনেক অনুরোধ এসেছে। ${wait} সেকেন্ড পরে আবার চেষ্টা করুন।` : `The assistant is receiving requests too quickly. Please retry in ${wait} seconds.`;
        if (sendButton) sendButton.disabled = true;
        if (cooldownTimer) clearTimeout(cooldownTimer);
        cooldownTimer = setTimeout(() => { if (!busy && sendButton) sendButton.disabled = false; }, wait * 1000);
      } else {
        text = isBangla ? 'এআই সহকারী এখন পাওয়া যাচ্ছে না। অনুগ্রহ করে +880 1921-515615 নম্বরে যোগাযোগ করুন বা Send Query পাঠান।' : 'The assistant is temporarily unavailable. Please call/WhatsApp +880 1921-515615 or use Send Query.';
      }
      appendMessage(text, 'assistant');
    } finally { busy = false; if (sendButton) sendButton.disabled = Date.now() < cooldownUntil; chatInput.focus(); }
  });

  leadForm.addEventListener('submit', async (event) => {
    event.preventDefault(); const submit = leadForm.querySelector('button[type="submit"]');
    const payload = Object.fromEntries(new FormData(leadForm).entries());
    if (!payload.conversation_summary) payload.conversation_summary = state.messages.slice(-12).map(item => `${item.role}: ${item.content}`).join('\n').slice(0, 4000);
    payload.follow_up_priority = /urgent|জরুরি|quick|today/i.test(`${payload.requested_products} ${payload.conversation_summary}`) ? 'High' : 'Medium';
    submit.disabled = true;
    try {
      const response = await fetch('/api/assistant/lead', {method: 'POST', headers: {'Content-Type': 'application/json', 'X-CSRFToken': csrf}, credentials: 'same-origin', body: JSON.stringify(payload)});
      const data = await response.json(); if (!response.ok) throw new Error(data.error || 'Could not save the inquiry.');
      appendMessage(data.message || 'Your inquiry has been sent.'); leadForm.reset(); leadForm.hidden = true;
    } catch (error) { appendMessage(error.message || 'Could not save the inquiry. Please call +880 1921-515615.'); }
    finally { submit.disabled = false; }
  });

  // pagehide is used as a best-effort final save. sessionStorage survives same-tab navigation
  // and is automatically cleared when the browser tab itself closes.
  window.addEventListener('pagehide', () => {
    if (shareCheckbox?.checked && state.messages.some(item => item.role === 'user')) {
      saveTranscript(false);
    }
  });
})();
