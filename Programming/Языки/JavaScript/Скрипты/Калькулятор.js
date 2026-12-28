function exf() {
  let a = prompt("Input your example");
  if (a == null) return;
  
  const [sqrt, abs] = [Math.sqrt, Math.abs];
  const perc = (numb) => {return numb / 100}
  const inf = Infinity;
  a = a.replace("^", "**");
  
  try {
    alert(eval(a));
  } catch {
    alert("Error in calculations");
  } finally {exf();}
}
exf()
