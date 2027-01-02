module top(input CLK, input [1:0] SI);
  parameter W = 1;
  localparam integer D = 2**W;
  reg [D-1:0] data2 [1:0];
  genvar i;
  for (i = 0; i < 2; i = i + 1) begin
    always @(posedge CLK)
      data2[i] <= {data2[i][D-2:0], SI[i]};
  end
endmodule
