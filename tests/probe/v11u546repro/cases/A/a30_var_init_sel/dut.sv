module dut(input clk, input [7:0] d, output [7:0] q);
  if (1) begin : g
    reg [7:0] r = 8'h5;
    logic [3:0] v = r[5:2];
    always @(posedge clk) r <= d;
    assign q = {4'b0, v};
  end
endmodule
