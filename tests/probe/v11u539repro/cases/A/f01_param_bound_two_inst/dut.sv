// loop bound a module parameter, two instances with different N
module m #(parameter int N = 2) (output [31:0] y);
  function int f(input int d);
    int t;
    t = 1;
    for (int i = 0; i < N; i++) t = t + 2;
    return t;
  endfunction
  assign y = f(1);
endmodule
module dut (output [31:0] y0, output [31:0] y1);
  m #(.N(0)) u0 (.y(y0));
  m #(.N(3)) u1 (.y(y1));
endmodule
