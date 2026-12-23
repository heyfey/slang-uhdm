package pk;
  typedef logic [3:0] t_t;
  typedef t_t a_t;
endpackage
module top(output logic [$bits(pk::a_t)-1:0] o = 4'h5, output logic [1:0] s [2], input logic [1:0] a);
  for (genvar i = 0; i < 2; i++) begin : g
    enum logic [1:0] {IDLE, RUN} st;
    assign st = a[i] ? RUN : IDLE;
    assign s[i] = st;
  end
endmodule
