module child #(parameter int A = 1, parameter bit B = 1) (output logic o);
  typedef enum logic {N, Y} e_t;
  localparam e_t X = e_t'(A && B);
  assign o = B;
endmodule
module top (output logic o);
  child u_c (.o(o));
endmodule
