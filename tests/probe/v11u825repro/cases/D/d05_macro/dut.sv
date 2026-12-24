`define TT logic [3:0]
module top(output logic [31:0] o);
  localparam int P = $size(`TT);
  assign o = P;
endmodule
