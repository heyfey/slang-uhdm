package p;
  typedef logic [2:0] id_t;
  typedef struct packed {
    logic [1:0] k;
    logic v;
  } s_t;
endpackage
module leaf #(
    parameter type rt_t = p::id_t [3:0],
    parameter type st_t = p::s_t [1:0],
    parameter type pt_t = logic [7:0],
    parameter int N = 2
) (
    input logic clk
);
  rt_t [1:0] a;
  rt_t [N-1:0] b;
  st_t [2:0] c;
  pt_t [1:0] d;
  rt_t e;
  wire rt_t [1:0] w;
  always_ff @(posedge clk) begin
    a <= '0;
    b <= '0;
    c <= '0;
    d <= '0;
    e <= '0;
  end
endmodule
module top (
    input logic clk
);
  typedef logic [4:0] wide_t;
  leaf u0 (.clk(clk));
  leaf #(
      .rt_t(wide_t [1:0]),
      .N(3)
  ) u1 (
      .clk(clk)
  );
  leaf #(p::id_t [5:0], p::s_t [3:0]) u2 (.clk(clk));
  leaf u3 (.clk(clk));
endmodule
