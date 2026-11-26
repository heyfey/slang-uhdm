module sub(input [1:0] a, output [1:0] y); assign y = a; endmodule
module dut(input clk, input [7:0] d, output [3:0] q);
  for (genvar i = 0; i < 2; i++) begin : g
    reg [3:0] r;
    always @(posedge clk) r <= d[4*i +: 4];
    sub u(.a(r[2*i +: 2]), .y(q[2*i +: 2]));
  end
endmodule
