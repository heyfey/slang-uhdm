module dut(input clk, input [7:0] d, output [7:0] q);
  if (1) begin : g
    reg [7:0] r = 8'h0;
    always @(posedge clk) r <= d;
    wire  w = r[0] | d[0];
    assign q = {7'b0, w};
  end
endmodule
