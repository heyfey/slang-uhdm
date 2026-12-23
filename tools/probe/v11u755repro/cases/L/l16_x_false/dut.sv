module child #(parameter int A = 1, parameter bit B = 1) (output logic o);
  localparam bit X = 1'b0 && 1'bx;
  assign o = B;
endmodule
module top (output logic o);
  child u_c (.o(o));
endmodule
