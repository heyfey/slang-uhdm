package p;
  typedef enum logic [1:0] {A = 0, B = 1, C = 2} e_t;
endpackage
module child #(parameter p::e_t P = p::A) (output logic [1:0] o);
  assign o = P;
endmodule
module top (output logic [1:0] o1, output logic [1:0] o2);
  child #(.P(p::B)) u1 (.o(o1));
  child u2 (.o(o2));
endmodule
