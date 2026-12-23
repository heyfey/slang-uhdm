typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
module sub(input s_t p [2], output logic [7:0] o); assign o = p[0]; endmodule
module dut(input s_t a [2], output logic [7:0] o, output logic [7:0] o2);
  sub u1 (.p(a), .o(o));
  sub u2 (.p(a), .o(o2));
endmodule
