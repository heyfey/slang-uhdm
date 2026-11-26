module dut(input wire clk, input wire [15:0] d, output wire [15:0] q);
  for (genvar i = 0; i < 2; i++) begin : g
    reg [7:0] r = 8'h00;
    always @(posedge clk) r <= d[8*i +: 8];
    assign q[8*i +: 8] = r;
  end
endmodule
