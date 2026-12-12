interface I #(parameter int W = 4) ();
  logic [W-1:0] d;
endinterface
module s (I x, output logic [3:0] o);
  assign o = x.d[3:0];
endmodule
module top #(parameter int P = 1) (output logic [3:0] o);
  I #(8) u();
  if (P == 1) begin : g
    s a(.x(u), .o(o));
  end
endmodule
