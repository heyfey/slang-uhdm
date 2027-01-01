module t(input clk);
  for (genvar i = 0; i < 2; i++) begin : g
    localparam logic [2:0][7:0] v [1:0] = '{
      '{8'h12, 8'h11, 8'h10},
      '{8'h22, 8'h21, 8'h20}
    };
    logic [23:0] o;
    always @(posedge clk) o <= v[i];
  end
endmodule
