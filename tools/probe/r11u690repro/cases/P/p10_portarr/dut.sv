interface I #(parameter int W = 4) ();
  logic [W-1:0] d;
endinterface
module s (I x[2], output logic [3:0] o);
  assign o = x[0].d[3:0];
endmodule
module top (output logic [3:0] o);
  I #(8) u[2]();
  s a(.x(u), .o(o));
endmodule
