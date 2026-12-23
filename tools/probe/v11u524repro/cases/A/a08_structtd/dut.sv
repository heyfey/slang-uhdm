package p;
  typedef struct packed { logic [1:0] a; logic [2:0] b; } s_t;
endpackage
module inner #(parameter type T = logic) (input T d, output T q);
  assign q = d;
endmodule
module dut(input p::s_t d, output p::s_t q);
  inner #(p::s_t) u_in (.d(d), .q(q));
endmodule
