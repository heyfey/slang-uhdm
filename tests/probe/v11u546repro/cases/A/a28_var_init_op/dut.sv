module dut(input clk, input [7:0] d, output [7:0] q);
  if (1) begin : g
    reg [7:0] r;
    logic [15:0] v = {r, r} + 16'd1;
    always @(posedge clk) r <= d;
    assign q = v[7:0];
  end
endmodule
