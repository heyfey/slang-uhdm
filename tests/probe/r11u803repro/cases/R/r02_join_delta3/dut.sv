// § pasteJoinedWrittenEnd803
`define NOT_SET(OP) (!(k & NO``OP)) ? 1'b0 : 1'b1
module top(output logic y);
  localparam int NOGGGGGGG = 2;
  int k;
  assign k = 3;
  assign y = `NOT_SET(GGGGGGG);
endmodule
