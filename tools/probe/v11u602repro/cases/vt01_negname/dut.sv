module top(output logic o);
  localparam int N = 1;
  localparam bit [N:-N] P = 3'b101;
  assign o = P[0];
endmodule
