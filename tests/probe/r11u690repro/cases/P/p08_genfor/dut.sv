interface I #(parameter int W = 4) ();
  logic [W-1:0] d;
endinterface
module s (I x, output logic [3:0] o);
  assign o = x.d[3:0];
endmodule
module top (output logic [2:0][3:0] o);
  for (genvar i = 0; i < 3; i++) begin : g
    I #(8) u();
    s a(.x(u), .o(o[i]));
  end
endmodule
