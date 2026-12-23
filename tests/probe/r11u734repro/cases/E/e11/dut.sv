package p;
  parameter logic [7:0] W = 8'd31;
endpackage
module top import p::*; #(
    parameter logic [W:0] P = 32'hac533bf4
) (output logic [31:0] o);
  assign o = P;
endmodule
