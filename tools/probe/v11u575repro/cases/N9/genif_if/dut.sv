module m #(parameter int N = 3) ();
  function automatic int f(int x);
    int r;
    int t;
    if (N > 2) r = 5;
    else r = 7;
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
