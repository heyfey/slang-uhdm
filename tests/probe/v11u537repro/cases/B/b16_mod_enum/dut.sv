module child #(parameter logic [1:0] Q = 0) (output logic [1:0] o);
  typedef enum logic [1:0] {A = 0, B = 1} e_t;
  parameter e_t P = A;
  assign o = P + Q;
endmodule
module top(output logic [1:0] o);
  child #(.Q(1)) u (.o(o));
endmodule
