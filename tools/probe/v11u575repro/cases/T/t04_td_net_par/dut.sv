module m #(parameter int N = 3) ();
  function automatic int f(int x);
    int r;
    if (N > 2) r = 5;
    else r = 7;
    return r;
  endfunction
  typedef logic [f(2):0] t_t;
  wire t_t w;
  assign w = '0;
endmodule
module top;
  logic [15:0] s;
  m #(.N(4)) u();
endmodule
