package p;
  typedef enum logic [1:0] {A = 0, B = 1, C = 2} e_t;
endpackage
module child #(parameter p::e_t P = p::A) (output logic o);
  assign o = 1'b1;
endmodule
module top (output logic o);
  child #(.P(p::B)) u (.o(o));
endmodule
