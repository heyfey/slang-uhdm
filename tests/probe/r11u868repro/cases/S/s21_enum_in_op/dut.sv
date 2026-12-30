// § enumMemberSelFold868
module top(output o);
  enum logic [6:0] { E = 7'h33 } v;
  assign o = E[0] & 1'b1;
endmodule
