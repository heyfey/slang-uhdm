module dff(input logic clk, input logic d, output logic q);
  always_ff @(posedge clk) q <= d;
endmodule
module dut(input logic clk, input logic [2:0] d, output logic [2:0] q);
  parameter Q = 2;
  if (Q == 1) begin
    assign q[0] = d[0];
  end else begin
    dff r0(.clk(clk), .d(d[0]), .q(q[0]));
  end
  if (Q == 1) begin
    assign q[2:1] = d[2:1];
  end else if (Q == 2) begin
    for (genvar i = 1; i < 3; i++) begin : arr
      dff r(.clk(clk), .d(d[i]), .q(q[i]));
    end
  end
endmodule
