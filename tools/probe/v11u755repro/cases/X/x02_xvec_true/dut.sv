module child #(parameter int A = 1, parameter bit B = 1) (output logic o);
  localparam bit X = (A > 0) && 4'b1x01;
  assign o = B;
endmodule
module top (output logic o);
  child u_c (.o(o));
endmodule
