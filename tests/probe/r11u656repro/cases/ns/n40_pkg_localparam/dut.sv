package p;
  typedef struct packed { logic [31:0] a; } s_t;
  localparam s_t P = '{a: '0};
endpackage
module child #(parameter logic [31:0] R = '0) ();
endmodule
module top;
  import p::*;
  child #(.R(P)) c ();
endmodule
