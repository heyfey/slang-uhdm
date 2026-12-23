module dff(input logic clk, input logic d, output logic q);
  always_ff @(posedge clk) q <= d;
endmodule
module sub #(parameter N = 2) (input logic clk, input logic [1:0] d, output logic [1:0] q);
  if (N == 1) begin
    dff r(.clk(clk), .d(d[0]), .q(q[0]));
    assign q[1] = d[1];
  end else begin
    for (genvar i = 0; i < N; i++) begin : arr
      dff r(.clk(clk), .d(d[i]), .q(q[i]));
    end
  end
endmodule
module dut(input logic clk, input logic [3:0] d, output logic [3:0] q);
  sub #(.N(1)) a(.clk(clk), .d(d[1:0]), .q(q[1:0]));
  sub #(.N(2)) b(.clk(clk), .d(d[3:2]), .q(q[3:2]));
endmodule
