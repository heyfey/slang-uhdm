package p;
  parameter int W = 32;
  typedef logic [W-1:0] t;
  parameter t D = 32'hac533bf4;
endpackage
module top import p::*; (output logic [31:0] o);
  if (1) begin : g
    localparam t P = D;
    assign o = P;
  end
endmodule
