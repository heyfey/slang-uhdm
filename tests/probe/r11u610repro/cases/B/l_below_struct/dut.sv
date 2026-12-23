typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
module sub(input s_t p [2], output logic [7:0] o); assign o = p[0]; endmodule
module mid(input s_t a [2], output logic [7:0] o);
  sub u (.p(a), .o(o));
endmodule
module dut(input s_t a [2], output logic [7:0] o);
  mid m (.a(a), .o(o));
endmodule
