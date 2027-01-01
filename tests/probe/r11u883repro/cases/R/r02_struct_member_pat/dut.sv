module t(input clk);
  typedef struct packed {
    logic [2:0][7:0] a;
  } s_t;
  localparam s_t v = '{'{8'h12, 8'h11, 8'h10}};
  logic [23:0] o;
  always @(posedge clk) o <= v.a;
endmodule
