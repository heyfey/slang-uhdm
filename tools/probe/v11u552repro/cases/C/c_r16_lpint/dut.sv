parameter [15:0] A = 16'd9;
module top(output logic o);
  localparam int M = A;
  assign o = 1'b0;
endmodule
