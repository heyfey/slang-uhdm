package p;
  typedef enum logic [6:0] { E = 7'h33 } e_t;
endpackage
module top(output o);
  assign o = p::E[0];
endmodule
