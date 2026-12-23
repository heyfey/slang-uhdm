module dut #(parameter int W = 8) (input logic clk, input logic [W-1:0] d, output logic [W-1:0] q [2]);
  function automatic int f(int a); return a / 2; endfunction
  always_ff @(posedge clk) q[1][0+:f(W)] <= d[3:0];
endmodule
