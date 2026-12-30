// § enumMemberSelFold868
module top(output o);
  typedef enum logic [6:0] { E = 7'h33 } e_t;
  assign o = E[0];
endmodule
