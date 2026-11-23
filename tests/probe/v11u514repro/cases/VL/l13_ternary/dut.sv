module top(input logic s, a, b, output logic o);
  let mux(sel, x, y) = sel ? x : y;
  assign o = mux(s, a, b);
endmodule
