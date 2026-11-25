// nested call inside a loop body
module dut (output [31:0] y);
  function int g(input int a);
    return a + 1;
  endfunction
  function int f(input int d);
    int t;
    t = 0;
    for (int i = 0; i < 3; i++) t = g(t);
    return t;
  endfunction
  assign y = f(1);
endmodule
