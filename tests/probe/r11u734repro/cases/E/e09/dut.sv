package p;
  parameter int W = 31;
endpackage
module sub import p::*; #(
    parameter logic [W:0] P = 32'hac533bf4
) (output logic [31:0] o);
  assign o = P;
endmodule
module top (output logic [95:0] o);
  for (genvar i = 0; i < 3; i++) begin : g
    sub u(.o(o[i*32 +: 32]));
  end
endmodule
