module dff(input logic clk, input logic d, output logic q);
  always_ff @(posedge clk) q <= d;
endmodule
module dut(input logic clk, input logic d, output logic q);
  parameter Q = 3;
  if (Q == 1) begin
    assign q = d;
  end else if (Q == 2) begin
    assign q = ~d;
  end else if (Q == 3) begin
    dff r(.clk(clk), .d(d), .q(q));
  end
endmodule
