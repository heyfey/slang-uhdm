package pk;
  parameter logic [3:0] RSP_DEFAULT = 4'h5;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
endpackage
module top(output pk::s_t o);
  if (1) begin : g
    assign o = '{a: pk::RSP_DEFAULT, b: 4'h1};
  end
endmodule
