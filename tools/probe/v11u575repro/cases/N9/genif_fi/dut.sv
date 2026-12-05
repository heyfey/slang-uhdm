module m #(parameter int N = 3) ();
  function automatic int f(int x);
    int r;
    int t;
    r = 0;
    for (int i = N; i < 6; i++) r = r + x;
    t = 9;
    return r;
  endfunction
  if (f(2) > 3) begin : g1
    logic a;
  end else begin : g2
    logic b;
  end
endmodule
module top;
  m #(.N(4)) u();
endmodule
