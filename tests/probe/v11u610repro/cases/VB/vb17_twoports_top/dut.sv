typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
module sub(input s_t p [2], input s_t q [2], output logic [7:0] o); assign o = p[0] ^ q[1]; endmodule
module dut(input s_t q [2], input s_t p [2], output logic [7:0] o);
  sub u (.q(p), .p(q), .o(o));
endmodule
