module top(output logic o);
  localparam bit [1:0] N = 2'b01;
  localparam bit [$bits(N):0] P = 2'b01;
  assign o = P[0];
endmodule
