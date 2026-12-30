// § enumMemberSelFold868
package p;
  typedef enum logic [6:0] { E = 7'h33 } e_t;
endpackage
module top(output o);
  import p::*;
  assign o = E[0];
endmodule
