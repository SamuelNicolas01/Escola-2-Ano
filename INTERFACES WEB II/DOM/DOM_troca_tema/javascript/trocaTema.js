document.addEventListener('DOMContentLoaded', function() {
    // Obtém os radiobuttons
    var claroRadioButton = document.getElementById('claro');
    var escuroRadioButton = document.getElementById('escuro');

    // Adiciona ouvintes de evento para os radiobuttons
    claroRadioButton.addEventListener('change', trocarTema);
    escuroRadioButton.addEventListener('change', trocarTema);

    // Função para trocar o tema
    function trocarTema() {
        // Obtém o elemento de estilo (link CSS)
        var estiloTema = document.getElementById('theme-style');

        // Verifica qual radiobutton está selecionado e altera o href do estilo
        if (claroRadioButton.checked) {
            estiloTema.href = 'css/temaclaro.css';
        } else if (escuroRadioButton.checked) {
            estiloTema.href = 'css/temaescuro.css';
        }
    }
});