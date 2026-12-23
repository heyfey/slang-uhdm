`define SL(OP) v[NO``OP ] & 1'b1
module top(output logic y);
  localparam int NOEEEEE = 2;
  logic [3:0] v;
  assign v = 4'h5;
  assign y = `SL(EEEEE);
endmodule
