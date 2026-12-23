interface I #(parameter int W = 4) ();
  logic [W-1:0] d;
endinterface
module s (I x, output logic [3:0] o);
  assign o = x.d[3:0];
endmodule
module m (I x, output logic [3:0] o);
  s a(.x(x), .o(o));
endmodule
module top (output logic [3:0] o);
  I #(8) u();
  m a(.x(u), .o(o));
endmodule
