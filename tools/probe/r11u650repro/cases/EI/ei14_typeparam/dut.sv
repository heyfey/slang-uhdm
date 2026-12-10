package p;
  typedef enum logic [1:0] { A, B, C } e_t;
endpackage
module sel #(parameter type T = logic, parameter T DEF = T'(0)) (output T o);
  assign o = DEF;
endmodule
module dut (output logic [2:0] o);
  typedef struct packed { logic x; p::e_t m; } s_t;
  s_t w;
  sel #(.T(s_t)) u (.o(w));
  assign o = w;
endmodule
