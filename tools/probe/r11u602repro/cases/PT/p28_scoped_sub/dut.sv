package pk;
  localparam int N = 2;
endpackage
module top import pk::*; (output logic o);
  localparam bit [pk::N-1:0] P = 3'b101;
  assign o = P[0];
endmodule
