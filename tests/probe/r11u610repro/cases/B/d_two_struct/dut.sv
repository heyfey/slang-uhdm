typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
module sub(input s_t p [2][2], output logic [7:0] o); assign o = 8'h0; endmodule
module dut(input s_t a [2][2], output logic [7:0] o);
  sub u (.p(a), .o(o));
endmodule
