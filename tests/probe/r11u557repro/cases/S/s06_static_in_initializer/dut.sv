// § requireConstantEval557: a static-local function folding a variable initializer
module dut;
  function int f(input int n);
    int t;
    t = n * 3;
    return t;
  endfunction
  int v = f(2);
endmodule
