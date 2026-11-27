let lastCalculation = null;

document.getElementById("calc-form").addEventListener("submit", async (event) => {
    // Prevent page reload
    event.preventDefault();

    // Get values from inputs
    const number1 = Number(document.getElementById("op1").value);
    const number2 = Number(document.getElementById("op2").value);


    if (lastCalculation && lastCalculation.number1 === number1 && lastCalculation.number2 === number2) {
        return;
    }

    lastCalculation = { number1, number2 };
    // Temporary local calculation
    //const result = number1 + number2;
    
    // Display result Classic only Browser
    //document.getElementById("output").textContent = `Result: ${result}`;

    const response = await fetch(
            "http://18.218.151.185:3000/add",
            {
                method: "POST",
                headers: {
                    "Content-Type": "application/json"
                },
                body: JSON.stringify({
                    number1,
                    number2
                })
            }
        );

        const data = await response.json();
        document.getElementById("output").textContent =
            `Result: ${data.value}`;
});
