package p;
  typedef enum logic [1:0] {A = 0, B = 1, C = 2} e_t;
endpackage
module child #(parameter p::e_t P = p::C) (output logic [1:0] o);
  localparam p::e_t L = P;
  assign o = L;
endmodule
module top(output logic [1:0] o);
  child #(.P(p::A)) u (.o(o));
endmodule
