// Shortcuts
const grid = document.getElementById('newsGrid');
const filterBtns = Array.from(document.querySelectorAll('.filter-btn'));
const catLinks = Array.from(document.querySelectorAll('.cat-link'));
const homeBtn = document.getElementById('homeBtn');
const searchInput = document.getElementById('searchInput');
const modalOverlay = document.getElementById('modalOverlay');
const modalClose = document.getElementById('modalClose');
const modalTitle = document.getElementById('modalTitle');
const modalImg = document.getElementById('modalImg');
const modalContent = document.getElementById('modalContent');
const readButtons = () => Array.from(document.querySelectorAll('.read-btn'));
const saveButtons = () => Array.from(document.querySelectorAll('.save-btn'));
const cards = () => Array.from(document.querySelectorAll('.card'));
const darkToggle = document.getElementById('darkToggle');

// UTIL: show/hide modal
function openModal(title, img, content){
    modalTitle.textContent = title;
    modalImg.src = img;
    modalImg.alt = title;
    modalContent.textContent = content;
    modalOverlay.style.display = 'flex';
    modalOverlay.setAttribute('aria-hidden','false');
}
function closeModal(){
    modalOverlay.style.display = 'none';
    modalOverlay.setAttribute('aria-hidden','true');
}

// FILTER: show only cards matching category
function filterCategory(cat){
    // highlight active button
    filterBtns.forEach(b => b.classList.toggle('active', b.dataset.cat === cat));
    // show/hide cards
    cards().forEach(card=>{
        const c = card.dataset.category || '';
        if(cat === 'all' || c === cat){
            card.style.display = '';
        } else {
            card.style.display = 'none';
        }
    });
    // scroll to grid
    document.querySelector('.container').scrollIntoView({behavior:'smooth'});
}

// Wire filter buttons
filterBtns.forEach(btn=>{
    btn.addEventListener('click', e=>{
        const cat = btn.dataset.cat || 'all';
        filterCategory(cat);
    });
});

// Wire mega menu links (not just scroll) -> filter by category
catLinks.forEach(link=>{
    link.addEventListener('click', e=>{
        e.preventDefault();
        const cat = link.dataset.cat;
        // set active on controls if exists, else still filter
        filterCategory(cat);
    });
});

// Home button: reset filters and scroll top
homeBtn.addEventListener('click', e=>{
    e.preventDefault();
    filterCategory('all'); // show all
    window.scrollTo({top:0, behavior:'smooth'});
});

// Search: filter by title/content live
searchInput.addEventListener('input', e=>{
    const q = e.target.value.trim().toLowerCase();
    cards().forEach(card=>{
        const title = (card.dataset.title || '').toLowerCase();
        const content = (card.dataset.content || '').toLowerCase();
        const match = title.includes(q) || content.includes(q);
        card.style.display = q ? (match ? '' : 'none') : '';
    });
});

// Read buttons -> open modal with full content
function wireReadButtons(){
    readButtons().forEach((btn, idx) => {
        btn.addEventListener('click', e=>{
            const card = btn.closest('.card');
            openModal(card.dataset.title, card.dataset.img, card.dataset.content);
        });
    });
}

// Save buttons -> mock saving to localStorage (favorites)
function wireSaveButtons(){
    saveButtons().forEach(btn=>{
        btn.addEventListener('click', e=>{
            const card = btn.closest('.card');
            const id = card.dataset.title;
            // store simple saved set
            const saved = JSON.parse(localStorage.getItem('savedArticles')||'[]');
            if(!saved.includes(id)){
                saved.push(id);
                localStorage.setItem('savedArticles', JSON.stringify(saved));
                btn.textContent = 'Tersimpan';
                btn.disabled = true;
            } else {
                // already saved
                btn.textContent = 'Tersimpan';
                btn.disabled = true;
            }
        });
    });
}

// Initial wiring
wireReadButtons();
wireSaveButtons();

// Modal close
modalClose.addEventListener('click', closeModal);
modalOverlay.addEventListener('click', (e)=>{
    if(e.target === modalOverlay) closeModal();
});

// Contact form handling (simple)
const contactForm = document.getElementById('contactForm');
const contactMsg = document.getElementById('contactMsg');
contactForm.addEventListener('submit', (e)=>{
    e.preventDefault();
    const name = document.getElementById('nama').value.trim();
    const email = document.getElementById('email').value.trim();
    const pesan = document.getElementById('pesan').value.trim();
    if(!name || !email || !pesan){
        contactMsg.textContent = 'Semua kolom wajib diisi.';
        contactMsg.style.color = '#b91c1c';
        return;
    }
    // mock send -> show success and reset
    contactMsg.textContent = 'Terima kasih! Pesan Anda telah terkirim.';
    contactMsg.style.color = '#065f46';
    contactForm.reset();
    setTimeout(()=> contactMsg.textContent = '', 5000);
});

// Dark mode toggle
darkToggle.addEventListener('click', ()=>{
    document.body.classList.toggle('dark');
});

// Make dynamic read/save wiring in case cards change
const observer = new MutationObserver(()=>{
    wireReadButtons();
    wireSaveButtons();
});
observer.observe(grid, {childList:true, subtree:true});

// keyboard escape to close modal
document.addEventListener('keydown', e=>{
    if(e.key === 'Escape') closeModal();
});
