// § pasteJoinedWrittenEnd803
`define PAR(OP) (NO``OP)
`define ID(X) X
module top(output logic [3:0] y);
  localparam logic [3:0] NOEEEEE = 4'h6;
  logic [3:0] k;
  assign k = 4'h3;
  assign y = `ID(k) & `PAR(EEEEE);
endmodule
