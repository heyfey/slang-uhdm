typedef enum logic [1:0] {A = 0, B = 1, C = 2} e_t;
module child #(parameter e_t P = A) (output logic [1:0] o);
  assign o = P;
endmodule
module top(output logic [1:0] o);
  child #(.P(C)) u (.o(o));
endmodule
