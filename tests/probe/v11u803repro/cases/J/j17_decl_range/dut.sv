`define DR(OP) logic [NO``OP-1:0] w_r
module top(output logic [1:0] y);
  localparam int NOEEEEE = 2;
  `DR(EEEEE);
  assign w_r = 2'b10;
  assign y = w_r;
endmodule
