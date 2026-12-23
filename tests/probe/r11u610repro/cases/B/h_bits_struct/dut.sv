typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
module sub(input int p, output logic [7:0] o); assign o = p; endmodule
module dut(input s_t a [2], output logic [7:0] o);
  sub u (.p($bits(a)), .o(o));
endmodule
