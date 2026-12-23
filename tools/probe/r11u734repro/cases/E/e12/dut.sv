package p;
  parameter int W = 31;
endpackage
module top import p::*; #(
    parameter logic [W:0] P = 32'hac533bf4
) (output logic [31:0] o);
  if (1) begin : g
    localparam logic [W:0] Q = P;
    assign o = Q;
  end
endmodule
