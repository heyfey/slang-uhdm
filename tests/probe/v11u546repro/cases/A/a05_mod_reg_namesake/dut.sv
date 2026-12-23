module dut(input clk, input [7:0] d, output [7:0] q, output [7:0] q2);
  reg [7:0] r;
  always @(posedge clk) r <= ~d;
  if (1) begin : g
    reg [7:0] r;
    always @(posedge clk) r <= d;
    assign q = r;
  end
  assign q2 = r;
endmodule
