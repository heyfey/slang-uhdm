module dut(input wire clk, input wire [7:0] d, output wire [7:0] q, output wire [7:0] q2);
  wire [7:0] r = d;
  assign q2 = r;
  if (1) begin : g
    reg [7:0] r = 8'h00;
    always @(posedge clk) r <= d;
    assign q = r;
  end
endmodule
