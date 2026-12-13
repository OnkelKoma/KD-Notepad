(() => {
    const $ = (id) => document.getElementById(id);
    const pad = $('pad');
    const preview = typeof GetParentResourceName === 'undefined';
    let state = {}, t = {};

    const post = (name, data) => {
        if (preview) return;
        fetch(`https://${GetParentResourceName()}/${name}`, { method: 'POST', body: JSON.stringify(data || {}) });
    };

    function applyLocale(lang) {
        t = (window.KD_LOCALES || {})[lang] || window.KD_LOCALES.en;
        document.querySelectorAll('[data-l]').forEach((el) => { el.textContent = t[el.dataset.l] || el.textContent; });
        $('title').placeholder = t.titlePh;
        $('text').placeholder = t.textPh;
    }

    function today() {
        const d = new Date();
        return `${String(d.getDate()).padStart(2, '0')}/${String(d.getMonth() + 1).padStart(2, '0')}/${d.getFullYear()}`;
    }

    function updateCount() {
        $('count').textContent = `${[...$('text').value].length} / ${state.maxText}`;
    }

    function openWrite(d) {
        state = d;
        pad.classList.remove('reading', 'hidden');
        $('actions').classList.remove('hidden');
        $('readActions').classList.add('hidden');
        $('title').maxLength = d.maxTitle;
        $('text').maxLength = d.maxText;
        $('title').value = '';
        $('text').value = '';
        $('sign').checked = false;
        $('signOpt').style.display = d.allowSign ? '' : 'none';
        $('signature').textContent = '';
        $('date').textContent = today();
        $('pages').textContent = d.pages != null ? t.pages.replace('%s', d.pages) : '';
        updateCount();
        setTimeout(() => $('text').focus(), 50);
    }

    function openRead(d) {
        state = d;
        pad.classList.add('reading');
        pad.classList.remove('hidden');
        $('actions').classList.add('hidden');
        $('readActions').classList.remove('hidden');
        $('readTitle').textContent = d.title || '';
        $('readText').textContent = d.text || '';
        $('signOpt').style.display = 'none';
        $('signature').textContent = d.signed || '';
        $('date').textContent = d.written || '';
        $('pages').textContent = '';
        $('count').textContent = '';
    }

    function close(send) {
        pad.classList.add('hidden');
        if (send) post('close');
    }

    $('text').addEventListener('input', updateCount);
    $('tear').addEventListener('click', () => {
        if (!$('text').value.trim()) { $('text').focus(); return; }
        post('tear', { slot: state.slot, title: $('title').value, text: $('text').value, sign: $('sign').checked });
        close(false);
    });
    $('cancel').addEventListener('click', () => close(true));
    $('closeRead').addEventListener('click', () => close(true));
    window.addEventListener('keydown', (e) => { if (e.key === 'Escape' && !pad.classList.contains('hidden')) close(true); });

    window.addEventListener('message', (e) => {
        const d = e.data || {};
        if (d.locale) applyLocale(d.locale);
        if (d.action === 'write') openWrite(d);
        else if (d.action === 'read') openRead(d);
        else if (d.action === 'close') pad.classList.add('hidden');
    });

    if (preview) {
        const q = new URLSearchParams(location.search);
        const lang = q.get('lang') || 'da';
        document.body.classList.add('preview');
        applyLocale(lang);
        openWrite({ slot: 1, maxTitle: 40, maxText: 800, allowSign: true, pages: 17 });
        $('title').value = lang === 'en' ? 'Meeting tonight' : 'Mødet i aften';
        $('text').value = lang === 'en'
            ? 'Pier 400, 23:30.\nCome alone and park around the back.\nBring the papers from last week.\n\nBurn this note.'
            : 'Kaj 400, kl. 23:30.\nKom alene og parkér bagved.\nHusk papirerne fra sidste uge.\n\nBrænd sedlen bagefter.';
        $('sign').checked = true;
        $('signature').textContent = 'M. Sørensen';
        pad.style.animation = 'none';
        updateCount();
    }
})();
