`define NS(OP) (!(k & NO``OP)) ? 1'b0 : 1'b1
module top(output logic y);
  localparam int NOE = 2;
  int k;
  assign k = 3;
  assign y = `NS(E);
endmodule
