module dff(input logic clk, input logic d, output logic q);
  always_ff @(posedge clk) q <= d;
endmodule
module dut(input logic clk, input logic [3:0] d, output logic [3:0] q);
  parameter P = 1;
  if (P) begin
    for (genvar i = 0; i < 2; i++) begin : outer
      if (P) begin
        for (genvar j = 0; j < 2; j++) begin : inner
          dff r(.clk(clk), .d(d[2*i+j]), .q(q[2*i+j]));
        end
      end
    end
  end
endmodule
