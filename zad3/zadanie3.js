const prompt = require('prompt-sync')();

function main() {
    const n = parseInt(prompt("Введите N: "));
    let result = "";
    
    for (let i = 0; i < n; i++) {
        const num = parseInt(prompt(""));
        if (isDigits(num)) {
            result += (result ? " " : "") + num;
        }
    }
    
    console.log(result || "не найдено");
}

function isDigits(num) {
    if (num < 10) return false;
    let digit = num % 10;
    while (num > 0) {
        if (num % 10 !== digit) {
            return false;
        }
        num = Math.floor(num / 10);
    }
    return true;
}


main();