parameter int signed A = -4;
module top(output logic o);
  localparam int M = A;
  assign o = 1'b0;
endmodule
