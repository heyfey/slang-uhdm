// § pasteJoinedWrittenEnd803
`define OPB(OP) \
  if (!(k & NO``OP)) \
    a = 1;
module top;
  localparam int NOEEEEE = 1, NOFFFFFF = 2, NOBB = 3;
  int k, a;
  initial begin
    `OPB(EEEEE)
    `OPB(FFFFFF)
    `OPB(BB)
  end
endmodule
