var formulario = document.getElementById("formulario");
var caixasDeTexto = document.getElementsByTagName("input");
var btCoresIguais = document.getElementById("btnCoresIguais");
var btCoresDiferentes = document.getElementById("btnCoresDiferentes");

btCoresIguais.addEventListener("click", function () {
	formulario.style.backgroundColor = "lightgrey";
	for(i=0;i<=2;i++){
		caixasDeTexto[i].style.backgroundColor = "lightyellow";
	}
});

btCoresDiferentes.addEventListener("click", function () {
	formulario.style.backgroundColor = "lightyellow";
	caixasDeTexto[0].style.backgroundColor = "lightgreen";
	caixasDeTexto[1].style.backgroundColor = "lightblue";
	caixasDeTexto[2].style.backgroundColor = "lightsalmon";
});

