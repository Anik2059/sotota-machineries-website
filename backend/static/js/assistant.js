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
  const csrf = document.querySelector('meta[name="csrf-token"]')?.content || '';
  const history = [];
  let busy = false;

  const addMessage = (text, role = 'bot', sources = []) => {
    const node = document.createElement('div');
    node.className = `sotota-ai-message ${role}`;
    node.textContent = text;
    messages.appendChild(node);
    (Array.isArray(sources) ? sources : []).forEach((source) => {
      if (!source || typeof source.url !== 'string' || !source.url.startsWith('https://')) return;
      const link = document.createElement('a');
      link.href = source.url;
      link.target = '_blank';
      link.rel = 'noopener noreferrer';
      link.textContent = `Reference: ${String(source.title || 'Manufacturer source').slice(0, 120)}`;
      node.appendChild(link);
    });
    messages.scrollTop = messages.scrollHeight;
    return node;
  };

  const togglePanel = (open) => {
    panel.hidden = !open;
    launch.setAttribute('aria-expanded', String(open));
    if (open) chatInput.focus();
  };
  launch.addEventListener('click', () => togglePanel(panel.hidden));
  close.addEventListener('click', () => togglePanel(false));
  leadToggle.addEventListener('click', () => {
    leadForm.hidden = !leadForm.hidden;
    if (!leadForm.hidden) leadForm.querySelector('input[name="customer_name"]').focus();
  });

  if (root.dataset.enabled !== 'true') {
    addMessage('The AI assistant is not connected yet. Please use Send Query or call/WhatsApp +880 1921-515615. পণ্যের দাম ও স্টক জানতে আমাদের সাথে সরাসরি যোগাযোগ করুন।');
  }

  chatForm.addEventListener('submit', async (event) => {
    event.preventDefault();
    const message = chatInput.value.trim();
    if (!message || busy) return;
    if (root.dataset.enabled !== 'true') {
      addMessage('The assistant is being configured. Please call/WhatsApp +880 1921-515615 or use Send Query.');
      return;
    }
    addMessage(message, 'user');
    chatInput.value = '';
    busy = true;
    const sendButton = chatForm.querySelector('button[type="submit"]');
    if (sendButton) sendButton.disabled = true;
    const pending = addMessage('একটু অপেক্ষা করুন… / Please wait…', 'bot');
    try {
      const response = await fetch('/api/assistant/chat', {
        method: 'POST',
        headers: {'Content-Type': 'application/json', 'X-CSRFToken': csrf},
        credentials: 'same-origin',
        body: JSON.stringify({message, history: history.slice(-6)})
      });
      const data = await response.json().catch(() => ({}));
      pending.remove();
      if (!response.ok) throw new Error(data.error || 'The assistant is temporarily unavailable. Please contact the shop.');
      addMessage(data.reply, 'bot', data.sources || []);
      history.push({role: 'user', content: message}, {role: 'assistant', content: data.reply});
      while (history.length > 8) history.shift();
    } catch (error) {
      pending.remove();
      addMessage(error.message || 'The assistant is temporarily unavailable. Call +880 1921-515615.');
    } finally {
      busy = false;
      if (sendButton) sendButton.disabled = false;
      chatInput.focus();
    }
  });

  leadForm.addEventListener('submit', async (event) => {
    event.preventDefault();
    const submit = leadForm.querySelector('button[type="submit"]');
    const formData = new FormData(leadForm);
    const payload = Object.fromEntries(formData.entries());
    if (!payload.conversation_summary) {
      payload.conversation_summary = history.slice(-6).map(item => `${item.role}: ${item.content}`).join('\n').slice(0, 4000);
    }
    payload.follow_up_priority = /urgent|জরুরি|quick|today/i.test(`${payload.requested_products} ${payload.conversation_summary}`) ? 'High' : 'Medium';
    submit.disabled = true;
    submit.textContent = 'Sending…';
    try {
      const response = await fetch('/api/assistant/lead', {
        method: 'POST',
        headers: {'Content-Type': 'application/json', 'X-CSRFToken': csrf},
        credentials: 'same-origin',
        body: JSON.stringify(payload)
      });
      const data = await response.json();
      if (!response.ok) throw new Error(data.error || 'Could not save the inquiry.');
      addMessage(data.message || 'Your inquiry has been sent. Thank you.');
      leadForm.reset();
      leadForm.hidden = true;
    } catch (error) {
      addMessage(error.message || 'Could not save the inquiry. Please call +880 1921-515615.');
    } finally {
      submit.disabled = false;
      submit.textContent = 'Send request';
    }
  });
})();
