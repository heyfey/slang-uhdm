interface I #(parameter int W = 4) ();
  logic [W-1:0] d;
endinterface
module s (I x, output logic [3:0] o);
  assign o = x.d[3:0];
endmodule
module top (output logic [3:0] o, output logic [3:0] o2, output logic [3:0] o3);
  I #(8) u();
  I #(6) v();
  s a(.x(u), .o(o));
  s b(.x(v), .o(o2));
  s c(.x(u), .o(o3));
endmodule
