module child #(parameter int A = 1, parameter bit B = 1) (output logic o);
  localparam bit X = 1'b1 && 4'd2;
  assign o = B;
endmodule
module top (output logic o);
  child u_c (.o(o));
endmodule
