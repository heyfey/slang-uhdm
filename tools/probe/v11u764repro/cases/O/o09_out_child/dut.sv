package pk;
  typedef struct packed {
    logic en;
    logic [3:0] cfg;
  } s_t;
  typedef enum logic [1:0] {A0, A1, A2} e_t;
  typedef logic [3:0] v_t;
endpackage
module c(
  input logic a,
  output pk::s_t [1:0] o
);
  if (1) begin : g
    assign o = '0;
  end
endmodule
module top(input logic a, output pk::s_t [1:0] o0, output pk::s_t [1:0] o1);
  c u0(.a(a), .o(o0));
  c u1(.a(a), .o(o1));
endmodule
