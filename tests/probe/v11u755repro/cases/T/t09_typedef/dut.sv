module child #(parameter int A = 1, parameter bit B = 1) (output logic o);
  typedef logic [1:0] w_t;
  localparam w_t X = A && B;
  assign o = B;
endmodule
module top (output logic o);
  child u_c (.o(o));
endmodule
