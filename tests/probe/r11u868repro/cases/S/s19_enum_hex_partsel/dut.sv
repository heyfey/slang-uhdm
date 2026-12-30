// § enumMemberSelFold868
module top(output [3:0] o);
  enum logic [7:0] { E = 8'hA5 } v;
  assign o = E[7:4];
endmodule
