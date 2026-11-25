// signed int local; loop never runs; negative literal is not a literal
module dut (output [31:0] y);
  function int f(input int d);
    int t;
    t = 32'sd7;
    for (int i = 0; i < 0; i++) t = -t;
    return t;
  endfunction
  assign y = f(1);
endmodule
