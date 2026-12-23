package pk;
  typedef enum logic [1:0] {A, B} e_t;
  typedef struct packed { e_t a; logic [1:0] b; } s_t;
endpackage
module leaf #(parameter type T = logic) (input T i, output T o);
  assign o = i;
endmodule
module dut (input logic [3:0] i, output logic [3:0] o);
  leaf #(.T(pk::s_t)) u (.i(i), .o(o));
endmodule
