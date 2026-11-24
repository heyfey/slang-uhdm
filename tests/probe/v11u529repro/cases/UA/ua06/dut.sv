module top(input logic clk, output logic [39:0] p1, output logic [39:0] p2, output logic [39:0] p3);
  always_comb p1 = 'h80000000;
  always_ff @(posedge clk) p2 <= 'sh80000000;
  always_comb begin
    p3 = 'h0;
    p3 = 'h80000000;
  end
endmodule
