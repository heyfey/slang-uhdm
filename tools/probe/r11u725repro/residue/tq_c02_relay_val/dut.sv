package pk;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  typedef enum logic [1:0] {E0, E1, E2} e_t;
  typedef logic [5:0] v_t;
endpackage
module c #(parameter type T = logic, parameter T X = '0) (output logic o);
  assign o = ^X;
endmodule
module m #(parameter type T = pk::s_t, parameter T Y = '0) (output logic o);
  c #(.T(T), .X(Y)) u (.o);
endmodule
module dut (output logic o);
  m u (.o);
endmodule
