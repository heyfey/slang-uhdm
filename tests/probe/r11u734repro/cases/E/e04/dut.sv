package p;
  parameter int W = 31;
endpackage
module top import p::*; (output logic [31:0] o);
  localparam logic [W:0] P = 32'hac533bf4;
  assign o = P;
endmodule
