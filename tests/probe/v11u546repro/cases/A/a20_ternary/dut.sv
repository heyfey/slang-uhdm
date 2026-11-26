module dut(input clk, input s, input [7:0] d, output [7:0] q);
  if (1) begin : g
    reg [7:0] r;
    always @(posedge clk) r <= d;
    assign q = s ? r : d;
  end
endmodule
