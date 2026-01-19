// Escuta o clique no ícone da extensão
chrome.action.onClicked.addListener((tab) => {
    // Injeta o script de conteúdo na aba ativa
    chrome.scripting.executeScript({
        target: { tabId: tab.id },
        files: ["content.js"]
    });
});
