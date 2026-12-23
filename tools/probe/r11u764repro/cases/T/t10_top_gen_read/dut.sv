package pk;
  parameter int unsigned W = 32'd1;
  parameter int unsigned N = 2;
  typedef struct packed {
    logic [W-1:0] rsp;
  } s_t;
  parameter s_t D = '0;
  typedef struct packed {
    s_t inner;
  } n_t;
  typedef s_t [N-1:0] sa_t;
endpackage
module top(
  input logic a,
  output pk::s_t [pk::N-1:0] o
);
  logic x;
  assign o = '0;
  if (1) begin : g
    assign x = o[0].rsp;
  end
endmodule
