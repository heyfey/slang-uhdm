module dff(input logic clk, input logic d, output logic q);
  always_ff @(posedge clk) q <= d;
endmodule
module dut(input logic clk, input logic [1:0] d, output logic [1:0] q);
  parameter P = 1;
  if (P) begin : nm
    if (P) begin
      for (genvar i = 0; i < 2; i++) begin : arr
        dff r(.clk(clk), .d(d[i]), .q(q[i]));
      end
    end
  end
endmodule
