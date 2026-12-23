module dff(input logic clk, input logic d, output logic q);
  always_ff @(posedge clk) q <= d;
endmodule
module dut(input logic clk, input logic [1:0] d, output logic [1:0] q, output logic [1:0] z);
  parameter P = 1;
  function automatic logic inv(input logic x); return ~x; endfunction
  if (P) begin
    for (genvar i = 0; i < 2; i++) begin : arr
      logic t, u;
      assign t = inv(d[i]);
      always_comb u = t ^ d[i];
      assign z[i] = u;
      dff r(.clk(clk), .d(t), .q(q[i]));
    end
  end
endmodule
