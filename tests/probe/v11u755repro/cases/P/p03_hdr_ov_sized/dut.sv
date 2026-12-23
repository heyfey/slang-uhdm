module child #(parameter int A = 1, parameter bit B = 1, parameter bit X = A && B) (output logic o);
  assign o = B;
endmodule
module top (output logic o);
  child #(.X(1'b0)) u_c (.o(o));
endmodule
