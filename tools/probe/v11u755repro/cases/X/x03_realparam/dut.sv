module child #(parameter int A = 1, parameter bit B = 1) (output logic o);
  parameter real R = 2.5;
  localparam bit X = R && B;
  assign o = B;
endmodule
module top (output logic o);
  child u_c (.o(o));
endmodule
