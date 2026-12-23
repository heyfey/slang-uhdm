module dff(input logic clk, input logic d, output logic q);
  always_ff @(posedge clk) q <= d;
endmodule
module dut(input logic clk, input logic [1:0] d, output logic [1:0] q, output logic [1:0] p);
  parameter P = 1;
  if (P) begin
    for (genvar i = 0; i < 2; i++) begin : arr
      dff r(.clk(clk), .d(d[i]), .q(q[i]));
    end
    for (genvar j = 0; j < 2; j++) begin : brr
      dff s(.clk(clk), .d(d[j]), .q(p[j]));
    end
  end
endmodule
