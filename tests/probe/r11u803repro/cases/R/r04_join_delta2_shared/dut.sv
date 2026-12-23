// § pasteJoinedWrittenEnd803
`define NOT_SET(OP) (!(k & NO``OP)) ? 1'b0 : 1'b1
module top(output logic y);
  localparam int NOFFFFFF = 2;
  int k;
  assign k = 3;
  assign y = `NOT_SET(FFFFFF);
endmodule
