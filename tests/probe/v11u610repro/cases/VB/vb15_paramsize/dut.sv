typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
module sub #(parameter int N = 2) (input s_t p [N], output logic [7:0] o); assign o = p[0]; endmodule
module dut #(parameter int N = 3) (input s_t a [N], output logic [7:0] o);
  sub #(.N(N)) u (.p(a), .o(o));
endmodule
