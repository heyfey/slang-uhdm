module top(output logic o);
  localparam int N = 1;
  localparam bit [(N):0] P = 2'b01;
  assign o = P[0];
endmodule
