module c #(parameter logic [2:0][7:0] V [1:0] = '{
    '{8'h12, 8'h11, 8'h10},
    '{8'h22, 8'h21, 8'h20}
  }) (input clk);
  logic [23:0] o;
  always @(posedge clk) o <= V[0];
endmodule
module t(input clk);
  c u1(clk);
endmodule
