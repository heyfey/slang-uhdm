typedef struct packed { logic [1:0] x; logic [1:0] y; } i_t;
typedef struct packed { i_t a; logic [3:0] b; } s_t;
module sub(input s_t p [2], output logic [7:0] o); assign o = p[0]; endmodule
module dut(input s_t a [2], output logic [7:0] o);
  sub u (.p(a), .o(o));
endmodule
