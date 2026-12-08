package pk;
  typedef enum logic [1:0] {A, B, C} e_t;
  typedef logic [2:0] l_t;
  typedef bit [2:0] b_t;
  typedef struct packed { logic a; logic [1:0] b; } n_t;
  typedef struct packed { bit a; logic [1:0] b; } nb_t;
  typedef struct packed { union packed { logic [1:0] a; logic [1:0] b; } m; logic z; } s_t;
endpackage

module kid #(parameter type T = logic) (input T i, output logic o);
  T r;
  assign r = i;
  assign o = ^r;
endmodule

module dut (input logic [3:0] i, output logic o);
  kid #(.T(pk::s_t)) u (.i(i), .o(o));
endmodule
