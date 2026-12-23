module dff(input logic clk, input logic d, output logic q);
  always_ff @(posedge clk) q <= d;
endmodule
module dut(input logic clk, input logic [1:0] d, output logic [1:0] q);
  parameter P = 1;
  parameter Q = 2;
  if (P) begin
    for (genvar i = 0; i < 2; i++) begin : arr
      if (Q == 1) begin
        assign q[i] = d[i];
      end else if (Q == 2) begin
        dff r(.clk(clk), .d(d[i]), .q(q[i]));
      end
    end
  end
endmodule
