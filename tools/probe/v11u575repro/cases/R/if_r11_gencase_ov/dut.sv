module m #(parameter int N = 3) ();
  function automatic int f(int x);
    int r;
    if (N > 2) r = 5;
    else r = 7;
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
