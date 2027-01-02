module top(input CLK, input [1:0] SI);
  parameter W = 1;
  localparam D = 2**W;
  reg [D-1:0] data2 [1:0];
  always @(posedge CLK)
    data2[0] <= {data2[0][D-2:0], SI[0]};
endmodule
