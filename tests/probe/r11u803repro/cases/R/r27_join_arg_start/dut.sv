// § pasteJoinedWrittenEnd803
`define PAR2(X, OP) (X & NO``OP)
module top(output logic [3:0] y);
  localparam logic [3:0] NOEEEEE = 4'h6;
  logic [3:0] k;
  assign k = 4'h3;
  assign y = `PAR2(k, EEEEE);
endmodule
