module dut(input clk, input [7:0] d, output [7:0] q);
  if (1) begin : g
    integer i;
    always @(posedge clk) i <= d;
    assign q = i[7:0];
  end
endmodule
