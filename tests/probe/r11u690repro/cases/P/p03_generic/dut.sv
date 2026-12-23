interface I #(parameter int W = 4) ();
  logic [W-1:0] d;
endinterface
module s (interface x, output logic [3:0] o);
  assign o = x.d[3:0];
endmodule
module top (output logic [3:0] o);
  I #(8) u();
  s a(.x(u), .o(o));
endmodule
