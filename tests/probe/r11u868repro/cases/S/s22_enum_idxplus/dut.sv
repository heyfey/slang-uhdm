// § enumMemberSelFold868
module top(output [1:0] o);
  enum logic [6:0] { E = 7'h33 } v;
  assign o = E[1 +: 2];
endmodule
