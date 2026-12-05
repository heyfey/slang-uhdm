module m #(parameter int N = 3) ();
  function automatic int f(int x);
    int r;
    int t;
    r = 0;
    for (int i = 0; i < 8; i = i + N) r = r + x;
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
