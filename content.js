(function () {
    console.log("🔓 Iniciando script de desbloqueio de Copiar/Colar...");

    // 1. Lista de eventos que costumam ser bloqueados
    const eventsToUnblock = [
        'copy',
        'paste',
        'cut',
        'contextmenu',
        'selectstart',
        'dragstart',
        'mousedown',
        'mouseup'
    ];

    // 2. Interceptação na Fase de Captura (A mais importante)
    // O 'true' no final garante que nosso evento rode ANTES dos eventos da página.
    eventsToUnblock.forEach(eventName => {
        window.addEventListener(eventName, function (e) {
            e.stopPropagation(); // Impede que o evento suba e alerte scripts de bloqueio
        }, true);
    });

    // 3. Limpeza de Atributos Inline (ex: onpaste="return false")
    // Usamos um setInterval curto para garantir que funcione mesmo em elementos carregados dinamicamente
    const cleaner = setInterval(() => {
        const elements = document.querySelectorAll('*');

        elements.forEach(el => {
            // Garante que o CSS permita seleção
            el.style.userSelect = 'text';
            el.style.webkitUserSelect = 'text'; // Para navegadores baseados em Webkit

            // Remove ouvintes inline
            eventsToUnblock.forEach(evt => {
                const onEvent = 'on' + evt;
                if (el.hasAttribute(onEvent) || el[onEvent]) {
                    el.removeAttribute(onEvent);
                    el[onEvent] = null;
                }
            });
        });
    }, 1000);

    // 4. Injeção de CSS Forçado
    // Cria uma tag de estilo para sobrescrever regras CSS que impedem a seleção
    const style = document.createElement('style');
    style.innerHTML = `
        *, input, textarea, [contenteditable] { 
            user-select: text !important; 
            -webkit-user-select: text !important; 
            -moz-user-select: text !important; 
            pointer-events: auto !important;
        }
    `;
    document.head.appendChild(style);

    console.log("✅ Travas de texto removidas com sucesso!");
    // Opcional: para o loop de limpeza após 10 segundos para economizar recursos
    setTimeout(() => clearInterval(cleaner), 10000);
})();
