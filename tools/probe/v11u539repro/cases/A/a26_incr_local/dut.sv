// local incremented with ++ inside a loop (not an assignment expression)
module dut (output [31:0] y);
  function int f(input int d);
    int t;
    t = 0;
    for (int i = 0; i < 4; i++) t++;
    return t;
  endfunction
  assign y = f(1);
endmodule
