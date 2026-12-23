typedef union packed { logic [7:0] w; logic [7:0] v; } u_t;
typedef struct packed { u_t a; } s_t;
module sub(input s_t p [2], output logic [7:0] o); assign o = p[0]; endmodule
module dut(input s_t a [2], output logic [7:0] o);
  sub u (.p(a), .o(o));
endmodule
