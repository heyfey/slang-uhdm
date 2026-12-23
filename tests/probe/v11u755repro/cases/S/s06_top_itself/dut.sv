module top #(parameter int A = 1, parameter bit B = 1) (output logic o);
  localparam bit X = A && B;
  assign o = B;
endmodule
