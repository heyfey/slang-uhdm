module top(output logic o);
  localparam int N = 2;
  localparam bit [N > 1 ? 1 : 2 : 0] P = 3'b101;
  assign o = P[0];
endmodule
