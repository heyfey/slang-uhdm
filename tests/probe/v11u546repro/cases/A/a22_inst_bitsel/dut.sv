module sub(input a, output y); assign y = ~a; endmodule
module dut(input clk, input [7:0] d, output q);
  if (1) begin : g
    reg [7:0] r;
    always @(posedge clk) r <= d;
    sub u(.a(r[2]), .y(q));
  end
endmodule
