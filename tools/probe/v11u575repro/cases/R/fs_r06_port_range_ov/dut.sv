module m #(parameter int N = 3) (input logic [f(2):0] a);
  function automatic int f(int x);
    int r;
    r = 0;
    for (int i = 0; i < N; i++) r = r + x;
    return r;
  endfunction
endmodule
module top;
  logic [15:0] s;
  m #(.N(4)) u(.a(s));
endmodule
