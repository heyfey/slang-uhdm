package pk;
  parameter int unsigned W = 32'd1;
  parameter int unsigned N = 2;
  typedef struct packed {
    logic [W-1:0] rsp;
  } s_t;
  parameter s_t D = '0;
endpackage
module c(
  input logic a,
  output pk::s_t [pk::N-1:0] o
);
  if (1) begin : g
    assign o = '{default: pk::D};
  end
endmodule
module top(input logic a, output pk::s_t [1:0] o);
  c u(.a, .o);
endmodule
