package pk;
  typedef struct packed {
    logic en;
    logic [3:0] cfg;
  } s_t;
  typedef struct packed {
    s_t inner;
  } n_t;
  typedef s_t [1:0] sa_t;
endpackage
module top(
  input logic a,
  output pk::n_t [1:0] o
);
  if (1) begin : g
    assign o = '0;
  end
endmodule
