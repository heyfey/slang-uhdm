// the same loop function called with two literal actuals
module dut (output [31:0] y, output [31:0] z);
  function int f(input int d);
    int t;
    t = 0;
    for (int i = 0; i < d; i++) t = t + 1;
    return t;
  endfunction
  assign y = f(0);
  assign z = f(3);
endmodule
