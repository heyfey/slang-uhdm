package p;
  typedef struct packed { logic [31:0] a; } s_t;
  parameter s_t P = '{a: '0};
endpackage
module child (output logic [31:0] o);
  import p::*;
  assign o = P;
endmodule
module top (output logic [31:0] o1, o2);
  child c1 (.o(o1));
  child c2 (.o(o2));
endmodule
