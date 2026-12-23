package pk;
  typedef struct packed { logic [3:0] a; logic [1:0] b; } s_t;
endpackage
module child #(parameter pk::s_t p = 10/0) (output logic [5:0] o);
  assign o = p;
endmodule
module top(output logic [5:0] o1, output logic [5:0] o2);
  child u1(.o(o1));
  child u2(.o(o2));
endmodule
