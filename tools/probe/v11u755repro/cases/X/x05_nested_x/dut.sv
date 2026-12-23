module child #(parameter int A = 1, parameter bit B = 1) (output logic o);
  localparam bit X = (A && 1'bx) || 1'b1;
  assign o = B;
endmodule
module top (output logic o);
  child u_c (.o(o));
endmodule
