module child #(parameter int A = 1, parameter bit B = 1, parameter bit X = A && B) (output logic o);
  assign o = B;
endmodule
module top (output logic o);
  localparam int Q = 3;
  child #(.X(Q && 0)) u_c (.o(o));
endmodule
