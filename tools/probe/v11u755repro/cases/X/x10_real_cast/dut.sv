module child #(parameter int A = 1, parameter bit B = 1) (output logic o);
  localparam bit X = int'(2.5) && B;
  assign o = B;
endmodule
module top (output logic o);
  child u_c (.o(o));
endmodule
