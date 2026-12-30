"""
models.py — SQLAlchemy database models
M/S. Sotota Machineries Store
"""

from flask_sqlalchemy import SQLAlchemy
from datetime import datetime, timezone

db = SQLAlchemy()


# ── NEW: Video Model ──────────────────────────────────────────────────
class Video(db.Model):
    __tablename__ = 'videos'

    id                = db.Column(db.Integer,     primary_key=True)
    title             = db.Column(db.String(250), nullable=False)
    description       = db.Column(db.Text)
    uploader_name     = db.Column(db.String(150), nullable=False)
    uploader_phone    = db.Column(db.String(20))
    uploader_location = db.Column(db.String(150))
    video_type        = db.Column(db.String(20),  default='customer')  # 'customer' or 'admin'
    video_url         = db.Column(db.Text)        # YouTube / Facebook link
    video_file        = db.Column(db.String(200)) # uploaded file
    thumbnail_url     = db.Column(db.Text)
    category          = db.Column(db.String(100))
    is_approved       = db.Column(db.Boolean,     default=False)
    views             = db.Column(db.Integer,     default=0)
    created_at        = db.Column(db.DateTime,    default=datetime.utcnow)

    def get_embed_url(self):
        url = self.video_url or ''
        if 'youtube.com/watch' in url:
            vid_id = url.split('v=')[-1].split('&')[0]
            return f"https://www.youtube.com/embed/{vid_id}"
        if 'youtu.be/' in url:
            vid_id = url.split('youtu.be/')[-1].split('?')[0]
            return f"https://www.youtube.com/embed/{vid_id}"
        return url


# ── NEW: Pre-Order Model (products NOT in stock) ──────────────────────
class PreOrder(db.Model):
    __tablename__ = 'preorders'

    id                  = db.Column(db.Integer,     primary_key=True)
    customer_name       = db.Column(db.String(150), nullable=False)
    customer_phone      = db.Column(db.String(20),  nullable=False)
    customer_district   = db.Column(db.String(100))
    customer_address    = db.Column(db.Text)
    product_name        = db.Column(db.String(250), nullable=False)
    product_category    = db.Column(db.String(100))
    product_description = db.Column(db.Text)
    quantity            = db.Column(db.Integer,     default=1)
    urgency             = db.Column(db.String(20),  default='normal')
    preferred_delivery  = db.Column(db.String(100))
    deposit_amount      = db.Column(db.String(50))
    special_notes       = db.Column(db.Text)
    order_number        = db.Column(db.String(64),  unique=True)
    status              = db.Column(db.String(30),  default='pending')
    admin_notes         = db.Column(db.Text)
    estimated_price     = db.Column(db.String(100))
    created_at          = db.Column(db.DateTime,    default=datetime.utcnow)
    updated_at          = db.Column(db.DateTime,    default=datetime.utcnow,
                                                    onupdate=datetime.utcnow)

    STATUS_LABELS = {
        'pending':    ('⏳ Pending Review',   'warning'),
        'confirmed':  ('✅ Confirmed',         'success'),
        'sourcing':   ('🔍 Sourcing Product',  'info'),
        'ready':      ('📦 Ready / Available', 'success'),
        'delivered':  ('🎉 Delivered',         'success'),
        'cancelled':  ('❌ Cancelled',         'danger'),
    }

    def status_label(self):
        return self.STATUS_LABELS.get(self.status, ('Unknown', 'secondary'))


# ── NEW: Pre-Book Offer (admin posts offers customers can book early) ─
class PreBookOffer(db.Model):
    __tablename__ = 'prebook_offers'

    id              = db.Column(db.Integer,     primary_key=True)
    product_name    = db.Column(db.String(250), nullable=False)
    product_name_bn = db.Column(db.String(250))
    product_brand   = db.Column(db.String(100))
    product_brand_bn = db.Column(db.String(100))
    product_model   = db.Column(db.String(100))
    category        = db.Column(db.String(100))
    description     = db.Column(db.Text)
    description_bn  = db.Column(db.Text)
    current_price   = db.Column(db.String(100))   # today's price
    expected_price  = db.Column(db.String(100))   # expected future price
    image_url       = db.Column(db.Text)
    image_file      = db.Column(db.String(200))
    offer_deadline  = db.Column(db.String(100))   # e.g. "Valid until 31 Dec 2024"
    offer_deadline_bn = db.Column(db.String(160))
    reason          = db.Column(db.Text)           # why price will increase
    reason_bn       = db.Column(db.Text)
    deposit_required= db.Column(db.String(100))   # e.g. "৳500 deposit"
    is_active       = db.Column(db.Boolean,       default=True)
    sort_order      = db.Column(db.Integer,       default=0)
    created_at      = db.Column(db.DateTime,      default=datetime.utcnow)

    def image(self):
        """Return the offer image URL, supporting Cloudinary and legacy uploads."""
        if self.image_file:
            if self.image_file.startswith(("http://", "https://")):
                return self.image_file
            return f"/static/uploads/{self.image_file}"
        return self.image_url or ""

# ── NEW: Pre-Book Booking (customer books a PreBookOffer) ─────────────
class PreBooking(db.Model):
    __tablename__ = 'prebookings'

    id                  = db.Column(db.Integer,     primary_key=True)
    customer_name       = db.Column(db.String(150), nullable=False)
    customer_phone      = db.Column(db.String(20),  nullable=False)
    customer_district   = db.Column(db.String(100))
    customer_address    = db.Column(db.Text)
    product_name        = db.Column(db.String(250), nullable=False)
    product_category    = db.Column(db.String(100))
    product_description = db.Column(db.Text)
    quantity            = db.Column(db.Integer,     default=1)
    urgency             = db.Column(db.String(20),  default='normal')
    preferred_delivery  = db.Column(db.String(100))
    deposit_amount      = db.Column(db.String(50))
    special_notes       = db.Column(db.Text)
    order_number        = db.Column(db.String(64),  unique=True)
    status              = db.Column(db.String(30),  default='pending')
    admin_notes         = db.Column(db.Text)
    estimated_price     = db.Column(db.String(100))
    created_at          = db.Column(db.DateTime,    default=datetime.utcnow)
    updated_at          = db.Column(db.DateTime,    default=datetime.utcnow,
                                                    onupdate=datetime.utcnow)

    STATUS_LABELS = {
        'pending':    ('⏳ Pending Review',   'warning'),
        'confirmed':  ('✅ Confirmed',         'success'),
        'processing': ('🔄 Processing',        'info'),
        'ready':      ('📦 Ready / Available', 'success'),
        'delivered':  ('🎉 Delivered',         'success'),
        'cancelled':  ('❌ Cancelled',         'danger'),
    }

    def status_label(self):
        return self.STATUS_LABELS.get(self.status, ('Unknown', 'secondary'))


class Category(db.Model):
    __tablename__ = 'categories'

    id          = db.Column(db.Integer,     primary_key=True)
    name        = db.Column(db.String(120), nullable=False)
    name_bn     = db.Column(db.String(120))
    slug        = db.Column(db.String(120), nullable=False, unique=True)
    icon        = db.Column(db.String(10))
    description = db.Column(db.Text)
    description_bn = db.Column(db.Text)
    page_file   = db.Column(db.String(80))   # e.g. 'machines.html'
    sort_order  = db.Column(db.Integer,     default=0)
    is_active   = db.Column(db.Boolean,     default=True)
    created_at  = db.Column(db.DateTime,    default=datetime.utcnow)

    products = db.relationship('Product', backref='category', lazy=True,
                               order_by='Product.sort_order')
    subcategories = db.relationship('Subcategory', backref='category', lazy=True,
                                    cascade='all, delete-orphan', order_by='Subcategory.sort_order')

    def to_dict(self):
        return {
            'id':          self.id,
            'name':        self.name,
            'name_bn':     self.name_bn or self.name,
            'description_bn': self.description_bn or self.description,
            'slug':        self.slug,
            'icon':        self.icon,
            'description': self.description,
            'page_file':   self.page_file,
        }


class Product(db.Model):
    __tablename__ = 'products'

    id             = db.Column(db.Integer,     primary_key=True)
    category_id    = db.Column(db.Integer,     db.ForeignKey('categories.id'), nullable=False)
    name           = db.Column(db.String(250), nullable=False)
    name_bn        = db.Column(db.String(250))
    brand          = db.Column(db.String(100))
    brand_bn       = db.Column(db.String(100))
    model_no       = db.Column(db.String(100))
    description    = db.Column(db.Text)
    description_bn = db.Column(db.Text)
    image_url      = db.Column(db.Text)        # external image URL
    image_file     = db.Column(db.String(200)) # uploaded file path
    image_url_2    = db.Column(db.Text)        # extra image 2 (URL)
    image_file_2   = db.Column(db.String(200)) # extra image 2 (uploaded)
    image_url_3    = db.Column(db.Text)        # extra image 3 (URL)
    image_file_3   = db.Column(db.String(200)) # extra image 3 (uploaded)
    sub_category   = db.Column(db.String(50))  # legacy text value
    subcategory_id = db.Column(db.Integer, db.ForeignKey('subcategories.id'), nullable=True, index=True)
    stock_status   = db.Column(db.String(30), nullable=False, default='unknown')
    availability_note = db.Column(db.String(500))
    external_reference_url = db.Column(db.Text)
    badge          = db.Column(db.String(20))  # Hot | New | Sale | Popular
    is_featured    = db.Column(db.Boolean,     default=False)
    is_new_arrival = db.Column(db.Boolean,     default=False)
    is_hot         = db.Column(db.Boolean,     default=False)
    wa_message     = db.Column(db.Text)        # custom WhatsApp message
    sort_order     = db.Column(db.Integer,     default=0)
    is_active      = db.Column(db.Boolean,     default=True)
    created_at     = db.Column(db.DateTime,    default=datetime.utcnow)
    updated_at     = db.Column(db.DateTime,    default=datetime.utcnow,
                                               onupdate=datetime.utcnow)
    gallery_images = db.relationship('ProductImage', backref='product', lazy=True,
                                     cascade='all, delete-orphan', order_by='ProductImage.sort_order')

    def image(self):
     if self.image_file:
        if self.image_file.startswith("http://") or self.image_file.startswith("https://"):
            return self.image_file
        return f"/static/uploads/{self.image_file}"
     return self.image_url or ""

    def all_images(self):
        """Return list of all available image URLs (up to 3)."""
        imgs = []
        main = self.image()
        if main: imgs.append(main)

        # image_file_2
        if self.image_file_2:
            if self.image_file_2.startswith("http://") or self.image_file_2.startswith("https://"):
                img2 = self.image_file_2
            else:
                img2 = f"/static/uploads/{self.image_file_2}"
        else:
            img2 = self.image_url_2 or ""
        if img2: imgs.append(img2)

        # image_file_3
        if self.image_file_3:
            if self.image_file_3.startswith("http://") or self.image_file_3.startswith("https://"):
                img3 = self.image_file_3
            else:
                img3 = f"/static/uploads/{self.image_file_3}"
        else:
            img3 = self.image_url_3 or ""
        if img3: imgs.append(img3)

        for gallery_item in (self.gallery_images or []):
            if gallery_item.image_url and gallery_item.image_url not in imgs:
                imgs.append(gallery_item.image_url)
        return imgs

    def to_dict(self):
        return {
            'id':          self.id,
            'name':        self.name,
            'name_bn':     self.name_bn or self.name,
            'brand':       self.brand,
            'brand_bn':    self.brand_bn or self.brand,
            'model':       self.model_no,
            'description': self.description,
            'description_bn': self.description_bn or self.description,
            'image':       self.image(),
            'images':      self.all_images(),
            'badge':       self.badge,
            'stock_status': self.stock_status or 'unknown',
            'availability_note': self.availability_note or '',
            'category':    self.category.name if self.category else '',
            'wa_message':  self.wa_message or f"{self.name} - please contact us for price and availability.",
            'wa_message_bn': f"{self.name_bn or self.name} সম্পর্কে দাম ও প্রাপ্যতা জানতে চাই।",
        }


class Review(db.Model):
    __tablename__ = 'reviews'

    id                = db.Column(db.Integer,     primary_key=True)
    reviewer_name     = db.Column(db.String(150), nullable=False)
    reviewer_location = db.Column(db.String(150))
    product_name      = db.Column(db.String(250))
    rating            = db.Column(db.SmallInteger)
    review_text       = db.Column(db.Text,        nullable=False)
    is_approved       = db.Column(db.Boolean,     default=False)
    created_at        = db.Column(db.DateTime,    default=datetime.utcnow)


class Subcategory(db.Model):
    __tablename__ = 'subcategories'

    id = db.Column(db.Integer, primary_key=True)
    category_id = db.Column(db.Integer, db.ForeignKey('categories.id', ondelete='CASCADE'), nullable=False, index=True)
    name = db.Column(db.String(120), nullable=False)
    name_bn = db.Column(db.String(120))
    slug = db.Column(db.String(140), nullable=False)
    icon = db.Column(db.String(20))
    banner_url = db.Column(db.Text)
    specification_template = db.Column(db.Text)
    specification_template_bn = db.Column(db.Text)
    sort_order = db.Column(db.Integer, default=0)
    is_active = db.Column(db.Boolean, default=True)
    created_at = db.Column(db.DateTime, default=datetime.utcnow)
    products = db.relationship('Product', backref='subcategory', lazy=True)
    __table_args__ = (db.UniqueConstraint('category_id', 'slug', name='uq_subcategory_category_slug'),)


class ProductImage(db.Model):
    __tablename__ = 'product_images'

    id = db.Column(db.Integer, primary_key=True)
    product_id = db.Column(db.Integer, db.ForeignKey('products.id', ondelete='CASCADE'), nullable=False, index=True)
    image_url = db.Column(db.Text, nullable=False)
    alt_text = db.Column(db.String(250))
    public_id = db.Column(db.String(250))
    sort_order = db.Column(db.Integer, default=0)
    created_at = db.Column(db.DateTime, default=datetime.utcnow)


class KnowledgeDocument(db.Model):
    __tablename__ = 'knowledge_documents'

    id = db.Column(db.Integer, primary_key=True)
    title = db.Column(db.String(250), nullable=False)
    source_url = db.Column(db.Text)
    source_type = db.Column(db.String(40), nullable=False, default='manual')
    language = db.Column(db.String(10), default='mixed')
    content = db.Column(db.Text, nullable=False)
    trust_level = db.Column(db.String(30), default='reference')
    is_active = db.Column(db.Boolean, default=True)
    is_approved = db.Column(db.Boolean, default=False)
    content_sha256 = db.Column(db.String(64), index=True)
    fetched_at = db.Column(db.DateTime)
    created_at = db.Column(db.DateTime, default=datetime.utcnow)
    updated_at = db.Column(db.DateTime, default=datetime.utcnow, onupdate=datetime.utcnow)


class KnowledgeQA(db.Model):
    __tablename__ = 'knowledge_qas'

    id = db.Column(db.Integer, primary_key=True)
    question = db.Column(db.String(1000), nullable=False)
    answer = db.Column(db.Text, nullable=False)
    language = db.Column(db.String(10), default='mixed')
    tags = db.Column(db.String(500))
    is_active = db.Column(db.Boolean, default=True)
    created_at = db.Column(db.DateTime, default=datetime.utcnow)
    updated_at = db.Column(db.DateTime, default=datetime.utcnow, onupdate=datetime.utcnow)


class CustomerInquiry(db.Model):
    __tablename__ = 'customer_inquiries'

    id = db.Column(db.Integer, primary_key=True)
    customer_name = db.Column(db.String(150), nullable=False)
    phone = db.Column(db.String(25), nullable=False, index=True)
    location = db.Column(db.String(150))
    requested_products = db.Column(db.Text)
    order_type = db.Column(db.String(30), default='information')
    language = db.Column(db.String(10), default='en')
    conversation_summary = db.Column(db.Text)
    follow_up_priority = db.Column(db.String(10), default='Medium')
    status = db.Column(db.String(20), default='new', index=True)
    source = db.Column(db.String(30), default='website')
    admin_notes = db.Column(db.Text)
    created_at = db.Column(db.DateTime, default=datetime.utcnow, index=True)
    updated_at = db.Column(db.DateTime, default=datetime.utcnow, onupdate=datetime.utcnow)


class SourceLink(db.Model):
    __tablename__ = 'source_links'

    id = db.Column(db.Integer, primary_key=True)
    url = db.Column(db.Text, nullable=False, unique=True)
    title = db.Column(db.String(250), nullable=False)
    source_type = db.Column(db.String(40), nullable=False, default='manufacturer')
    fetch_status = db.Column(db.String(30), default='pending')
    notes = db.Column(db.String(500))
    created_at = db.Column(db.DateTime, default=datetime.utcnow)
    updated_at = db.Column(db.DateTime, default=datetime.utcnow, onupdate=datetime.utcnow)


class AssistantConversation(db.Model):
    """Customer-approved assistant transcript shared with the shop team."""
    __tablename__ = 'assistant_conversations'

    id = db.Column(db.Integer, primary_key=True)
    conversation_key = db.Column(db.String(80), nullable=False, unique=True, index=True)
    language = db.Column(db.String(12), nullable=False, default='en')
    page_path = db.Column(db.String(500))
    transcript = db.Column(db.Text, nullable=False)
    message_count = db.Column(db.Integer, nullable=False, default=0)
    is_reviewed = db.Column(db.Boolean, nullable=False, default=False, index=True)
    created_at = db.Column(db.DateTime(timezone=True), nullable=False, default=lambda: datetime.now(timezone.utc), index=True)
    updated_at = db.Column(db.DateTime(timezone=True), nullable=False, default=lambda: datetime.now(timezone.utc), onupdate=lambda: datetime.now(timezone.utc))
