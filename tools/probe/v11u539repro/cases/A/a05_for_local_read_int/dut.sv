// for loop accumulates a local; int return reads it
module dut (output [31:0] y);
  function int f(input int d);
    int t;
    t = 1;
    for (int i = 0; i < 4; i++) t = t + i;
    return t;
  endfunction
  assign y = f(1);
endmodule
