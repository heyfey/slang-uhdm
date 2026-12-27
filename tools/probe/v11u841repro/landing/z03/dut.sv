`define W 8
`define RNG(n) [(n)-1:0]
`define ADD(a, b) ((a) + (b))
`define DECL(name, n) \
  logic `RNG(n) name; \
  logic `RNG(n) name``_q
`define FF(clk, d, q) \
  always_ff @(posedge clk) begin \
    q <= d; \
  end
module top (
  input  logic          clk,
  input  logic `RNG(`W) a,
  input  logic `RNG(`W) b,
  output logic `RNG(`W) y
);
  `DECL(s, `W);
  assign s = `ADD(a, b);
  `FF(clk, s, s_q)
  assign y = `ADD(s_q,
                  `W'd1);
  localparam int N = `ADD(`W, 1);
  logic `RNG(N) t;
  assign t = N'(`ADD(a, `ADD(b, 1)));
endmodule
