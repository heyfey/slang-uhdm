package pk;
  typedef logic [3:0] t_t;
  typedef t_t a_t;
endpackage
module ch(input logic a, output logic y);
  assign y = ~a;
endmodule
module top(input logic [$bits(pk::a_t)-1:0] a, output logic [3:0] o, output logic [1:0] s [2]);
  ch c [3:0] (.a(a), .y(o));
  for (genvar i = 0; i < 2; i++) begin : g
    enum logic [1:0] {IDLE, RUN} st;
    assign st = a[i] ? RUN : IDLE;
    assign s[i] = st;
  end
endmodule
