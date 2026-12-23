interface I #(parameter int W = 4) ();
  localparam int L = W * 2;
  logic [L-1:0] d;
endinterface
module s (I x, output logic [3:0] o);
  assign o = x.d[3:0];
endmodule
module top (output logic [3:0] o);
  I #(8) u();
  s a(.x(u), .o(o));
endmodule
