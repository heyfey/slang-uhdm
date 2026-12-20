package lp;
  localparam int A = 1;
  localparam bit X = A && 1'b1;
endpackage
module top (output logic o);
  assign o = 1'b1;
endmodule
