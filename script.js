function changeTheme() {

    document.body.classList.toggle("dark");

    const status = document.getElementById("status");

    if (document.body.classList.contains("dark")) {
        status.textContent = "Tmavý režim aktivní";
    } else {
        status.textContent = "Světlý režim aktivní";
    }

}
document.getElementById("button").addEventListener("click", changeTheme);