package pk;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  typedef enum logic [1:0] {E0, E1, E2} e_t;
  typedef logic [5:0] v_t;
endpackage
module c #(parameter type T = logic [3:0], parameter T X [2] = '{4'h1, 4'h2}) (output logic o);
  assign o = ^X[0];
endmodule
module dut (output logic o);
  c u (.o);
endmodule
