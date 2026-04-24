function validar() {
    let nome = frmContato.nome.value.trim();
    let fone = frmContato.fone.value.trim();
    let email = frmContato.email.value.trim();
    let senha = frmContato.senha.value.trim();

    // Validação do nome
   

    // Validação de e-mail
    let emailRegex = /^[^\\s@]+@[^\\s@]+\\.[^\\s@]+$/;
    if (email === "") {
        alert("Preencha o campo E-mail!");
        frmContato.email.focus();
        return false;
    }
    if (!emailRegex.test(email)) {
        alert("Digite um e-mail válido!");
        frmContato.email.focus();
        return false;
    }

    // Validação da senha
    if (senha === "") {
        alert("Preencha o campo Senha!");
        frmContato.senha.focus();
        return false;
    }
    if (senha.length < 4) {
        alert("A senha deve ter no mínimo 4 caracteres!");
        frmContato.senha.focus();
        return false;
    }

    // Se tudo estiver correto
    alert("Cadastro realizado com sucesso!");
    return true;
}
