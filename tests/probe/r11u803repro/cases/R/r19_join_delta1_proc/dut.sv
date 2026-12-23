// § pasteJoinedWrittenEnd803
`define NOT_SET(OP) (!(k & NO``OP))
module top;
  localparam int NOEEEEE = 2;
  int k, a;
  initial begin
    k = 3;
    if (`NOT_SET(EEEEE)) a = 1;
    $display("%0d", `NOT_SET(EEEEE));
  end
endmodule
