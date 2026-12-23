module sub(input [3:0] a, output [3:0] y); assign y = ~a; endmodule
module dut(input clk, input [7:0] d, output [3:0] q);
  if (1) begin : g
    reg [7:0] r = 8'h00;
    always @(posedge clk) r <= d;
    sub u(.a(r[3:0]), .y(q));
  end
endmodule
