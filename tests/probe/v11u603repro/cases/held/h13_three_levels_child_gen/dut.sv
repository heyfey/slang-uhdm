module dff(input logic clk, input logic d, output logic q);
  always_ff @(posedge clk) q <= d;
endmodule
module leaf(input logic clk, input logic [1:0] d, output logic [1:0] q);
  for (genvar m = 0; m < 2; m++) begin : lg
    dff f(.clk(clk), .d(d[m]), .q(q[m]));
  end
endmodule
module mid(input logic clk, input logic [1:0] d, output logic [1:0] q);
  leaf l(.clk(clk), .d(d), .q(q));
endmodule
module dut(input logic clk, input logic [3:0] d, output logic [3:0] q);
  parameter P = 1;
  if (P) begin
    for (genvar i = 0; i < 2; i++) begin : arr
      mid m(.clk(clk), .d(d[2*i +: 2]), .q(q[2*i +: 2]));
    end
  end
endmodule
