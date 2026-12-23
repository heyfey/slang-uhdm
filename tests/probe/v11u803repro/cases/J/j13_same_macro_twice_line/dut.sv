`define NS(OP) (!(k & NO``OP))
module top(output logic y);
  localparam int NOEEEEE = 2;
  localparam int NOXX = 1;
  int k;
  assign k = 3;
  assign y = `NS(EEEEE) | `NS(XX);
endmodule
