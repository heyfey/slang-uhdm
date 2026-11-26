module child #(parameter int W = 4)(input clk, input [W-1:0] d, output [W-1:0] q);
  if (W > 2) begin : g
    reg [W-1:0] r = '0;
    always @(posedge clk) r <= d;
    assign q = r;
  end else begin : h
    assign q = d;
  end
endmodule
module dut(input clk, input [7:0] d, output [7:0] q, output [1:0] q2);
  child #(8) c0(clk, d, q);
  child #(2) c1(clk, d[1:0], q2);
endmodule
