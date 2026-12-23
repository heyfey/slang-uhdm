interface I #(parameter int W = 4) ();
  logic [W-1:0] d;
endinterface
module s (I x, output logic [3:0] o);
  assign o = x.d[3:0];
endmodule
module top (output logic [3:0] o, output logic [3:0] o2);
  I #(8) u();
  s a(.x(u), .o(o));
  s b(.x(u), .o(o2));
endmodule
