package p;
  typedef enum logic [1:0] {A = 0, B = 1, C = 2} e_t;
  typedef enum logic {X = 0, Y = 1} f_t;
endpackage
module child #(parameter p::e_t P = p::A, parameter p::f_t Q = p::Y) (output logic [2:0] o);
  assign o = {P, Q};
endmodule
module top(output logic [2:0] o);
  child #(.P(p::C), .Q(p::X)) u (.o(o));
endmodule
