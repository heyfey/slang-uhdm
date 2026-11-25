// the loop computes the value it started with (int)
module dut (output [31:0] y);
  function int f(input int d);
    int t;
    t = 0;
    for (int i = 0; i < 3; i++) t = t & 0;
    return t;
  endfunction
  assign y = f(1);
endmodule
