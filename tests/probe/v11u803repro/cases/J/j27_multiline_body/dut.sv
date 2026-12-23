`define ML(OP) \
  (!(k & NO``OP)) ? 1'b0 : \
  1'b1
module top(output logic y);
  localparam int NOEEEEE = 2;
  int k;
  assign k = 3;
  assign y = `ML(EEEEE);
endmodule
