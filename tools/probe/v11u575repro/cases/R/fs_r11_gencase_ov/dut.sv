module m #(parameter int N = 3) ();
  function automatic int f(int x);
    int r;
    r = 0;
    for (int i = 0; i < N; i++) r = r + x;
    return r;
  endfunction
  case (f(2))
    5: begin : c5 logic a; end
    default: begin : cd logic b; end
  endcase
endmodule
module top;
  m #(.N(4)) u();
endmodule
