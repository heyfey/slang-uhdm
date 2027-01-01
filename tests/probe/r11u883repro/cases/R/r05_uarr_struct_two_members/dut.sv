module t(input clk);
  typedef struct packed {
    logic [1:0][7:0] a;
    logic [7:0] b;
  } s_t;
  localparam s_t v [1:0] = '{
    '{'{8'h11, 8'h10}, 8'h1f},
    '{'{8'h21, 8'h20}, 8'h2f}
  };
  logic [15:0] o;
  always @(posedge clk) o <= v[0].a;
endmodule
