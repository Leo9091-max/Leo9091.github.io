<!DOCTYPE html>
<html lang="it">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Selezionatore di Parole Casuali</title>
  <style>
    body {
      font-family: Arial, sans-serif;
      background: #f3f6fa;
      display: flex;
      flex-direction: column;
      align-items: center;
      justify-content: flex-start;
      min-height: 100vh;
      padding: 20px;
    }
    h1 {
      color: #2c3e50;
    }
    input {
      padding: 8px;
      width: 250px;
      border-radius: 8px;
      border: 1px solid #bbb;
    }
    button {
      margin: 5px;
      padding: 8px 15px;
      border: none;
      border-radius: 8px;
      cursor: pointer;
      background-color: #3498db;
      color: white;
      font-weight: bold;
    }
    button:hover {
      background-color: #2980b9;
    }
    .word {
      margin: 15px;
      font-size: 1.4em;
      color: #34495e;
      font-weight: bold;
    }
    .list {
      margin-top: 10px;
      font-style: italic;
      color: #555;
    }
  </style>
</head>
<body>
  <h1>🎲 Selezionatore di Parole Casuali</h1>
  
  <input id="inputParole" placeholder="Inserisci parole separate da virgole" />
  <button onclick="aggiungiParole()">Aggiungi</button>
  
  <div class="list" id="lista"></div>
  
  <button onclick="estraiParola()">Estrai parola casuale</button>
  
  <div class="word" id="parola"></div>
  
  <div>
    <button id="rimuovi" onclick="rimuoviParola()" disabled>Rimuovi parola</button>
    <button id="mantieni" onclick="mantieniParola()" disabled>Mantieni parola</button>
  </div>

  <script>
    let parole = [];
    let parolaCorrente = null;

    function aggiornaLista() {
      document.getElementById("lista").textContent = "Lista parole: " + (parole.length ? parole.join(", ") : "vuota");
    }

    function aggiungiParole() {
      const input = document.getElementById("inputParole");
      // Dividiamo per virgola e rimuoviamo spazi vuoti
      const nuove = input.value.split(",").map(x => x.trim()).filter(x => x.length > 0);
      if (nuove.length > 0) {
        parole.push(...nuove);
        input.value = "";
        aggiornaLista();
      } else {
        alert("Inserisci almeno una parola, separate da virgole.");
      }
    }

    function estraiParola() {
      if (parole.length === 0) {
        alert("Lista vuota! Aggiungi nuove parole.");
        return;
      }
      parolaCorrente = parole[Math.floor(Math.random() * parole.length)];
      document.getElementById("parola").textContent = parolaCorrente;
      document.getElementById("rimuovi").disabled = false;
      document.getElementById("mantieni").disabled = false;
    }

    function rimuoviParola() {
      if (parolaCorrente) {
        parole = parole.filter(p => p !== parolaCorrente);
        document.getElementById("parola").textContent = `'${parolaCorrente}' rimossa!`;
        parolaCorrente = null;
        aggiornaLista();
        document.getElementById("rimuovi").disabled = true;
        document.getElementById("mantieni").disabled = true;
      }
    }

    function mantieniParola() {
      document.getElementById("parola").textContent = `'${parolaCorrente}' mantenuta.`;
      parolaCorrente = null;
      document.getElementById("rimuovi").disabled = true;
      document.getElementById("mantieni").disabled = true;
    }

    aggiornaLista();
  </script>
</body>
</html>
