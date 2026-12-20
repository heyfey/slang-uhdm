module child #(parameter int A = 1, parameter bit B = 1) (output logic o);
  localparam bit X = A && B;
  assign o = B;
endmodule
module top (output logic [2:0] o);
  child u0 (.o(o[0]));
  child #(.A(0)) u1 (.o(o[1]));
  child #(.B(0)) u2 (.o(o[2]));
endmodule
