typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
module sub #(parameter type T = s_t) (input T p [2], output logic [7:0] o); assign o = p[0]; endmodule
module dut #(parameter type T = s_t) (input T a [2], output logic [7:0] o);
  sub #(.T(T)) u (.p(a), .o(o));
endmodule
