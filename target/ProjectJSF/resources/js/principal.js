//Cambiar el titulo y limpia contenedores
function handleCreateDialogOpen(){
	const dialog = PF('myDialogWidget');
        dialog.jq.find('.ui-dialog-title').text('Agregar Usuario');
       
        PF('nombreWidget').jq.val("");
        PF('apellidoWidget').jq.val("");
        PF('emailWidget').jq.val("");
        PF('carnetWidget').jq.val("");
		
        const calendarWidget = PF('calendarWidget');
        const rolWidget = PF('rolWidget');

        if (calendarWidget) {
            calendarWidget.setDate(null);
        }

        if (rolWidget) {
            //rolWidget.clear();
        }
}
//Quita inputs marcados en rojo
function clearValidationErrors() {
    document.querySelectorAll('.ui-state-error').forEach(function(el) {
        el.classList.remove('ui-state-error');
    });
}
//Cambiar el titulo al dar clic en el boton editar de una fila de un datatable
function handleEditDialogOpen() {
    const dialog = PF('myDialogWidget');
    if (dialog) {
        dialog.jq.find('.ui-dialog-title').text('Editar Usuario');
        
        dialog.show();
    }
}
