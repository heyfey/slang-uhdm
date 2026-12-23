package lp;
  localparam bit K = 1;
endpackage
module child #(parameter int A = 1, parameter bit B = 1) (output logic o);
  localparam bit X = lp::K && B;
  assign o = B;
endmodule
module top (output logic o);
  child u_c (.o(o));
endmodule
