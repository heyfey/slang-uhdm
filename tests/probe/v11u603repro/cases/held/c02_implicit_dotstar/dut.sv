module dff(input logic clk, input logic d, output logic q);
  always_ff @(posedge clk) q <= d;
endmodule
module dut(input logic clk, input logic [1:0] dv, output logic [1:0] qv);
  parameter P = 1;
  if (P) begin
    for (genvar i = 0; i < 2; i++) begin : arr
      logic d, q;
      assign d = dv[i];
      assign qv[i] = q;
      dff r1(.clk, .d, .q);
      dff r2(.*);
    end
  end
endmodule
