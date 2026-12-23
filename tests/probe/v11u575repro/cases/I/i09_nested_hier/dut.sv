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
module mid #(parameter int K = 1) ();
  m #(.N(K)) um();
endmodule
module top;
  mid #(.K(4)) a();
  mid #(.K(1)) b();
endmodule
