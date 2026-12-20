module child #(parameter int A = 1, parameter bit B = 1) (output logic o);
  localparam signed [3:0] X = A && B;
  assign o = B;
endmodule
module top (output logic o);
  child u_c (.o(o));
endmodule
