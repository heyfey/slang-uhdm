module dff(input logic clk, input logic d, output logic q);
  always_ff @(posedge clk) q <= d;
endmodule
module dut(input logic clk, input logic d, output logic q);
  parameter Q = 2;
  if (Q == 1) begin
    assign q = d;
  end else if (Q == 2) begin
    if (1) begin : nb
      dff r(.clk(clk), .d(d), .q(q));
    end
  end
endmodule
