module child #(parameter int A = 1, parameter bit B = 1) (output logic o);
  localparam bit X = A && B;
  assign o = B;
endmodule
module top (output logic o);
  child #(.B(1'b0)) u_c (.o(o));
endmodule
