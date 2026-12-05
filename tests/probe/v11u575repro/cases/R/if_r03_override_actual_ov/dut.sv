module c #(parameter int Q = 1) ();
  logic [Q:0] o;
endmodule
module m #(parameter int N = 3) ();
  function automatic int f(int x);
    int r;
    if (N > 2) r = 5;
    else r = 7;
    return r;
  endfunction
  c #(.Q(f(2))) uc();
endmodule
module top;
  m #(.N(4)) u();
endmodule
