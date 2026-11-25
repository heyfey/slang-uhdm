package p;
  typedef enum logic [1:0] {A = 0, B = 1, C = 2} e_t;
endpackage
module child #(parameter p::e_t P = p::A, parameter int N = 1) (output logic [1:0] o);
  assign o = P;
endmodule
module top(output logic [1:0] o);
  child #(.N(2)) u (.o(o));
endmodule
