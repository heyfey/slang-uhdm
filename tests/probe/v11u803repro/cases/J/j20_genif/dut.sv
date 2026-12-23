`define NS(OP) (!(k & NO``OP))
module top(output logic y);
  localparam int NOEEEEE = 2;
  int k;
  assign k = 3;
  if (1) begin : g
    assign y = `NS(EEEEE);
  end
endmodule
