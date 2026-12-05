module m #(parameter int N = 3) ();
  function automatic int f(int x);
    int r;
    int t;
    if (N > 2) r = 5;
    else r = 7;
    t = 9;
    return r;
  endfunction
  wire [f(2):0] w;
  assign w = '0;
endmodule
module top;
  m #(.N(4)) u();
endmodule
