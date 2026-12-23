module m #(parameter int N = 3) ();
  function automatic int f(int x);
    int r;
    if (N > 2) r = 5;
    else r = 7;
    return r;
  endfunction
  localparam int Q = f(2);
  logic [Q:0] o;
endmodule
module top;
  m #(.N(4)) u1();
  m #(.N(1)) u2();
endmodule
