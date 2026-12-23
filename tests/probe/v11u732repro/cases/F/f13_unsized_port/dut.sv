package pk;
  typedef enum logic [1:0] { K0, K1, K2 } k_t;
  typedef struct packed { int unsigned idx; logic [31:0] lo; logic [31:0] hi; } rule_t;
  typedef struct packed { logic f; logic [6:0] g; } small_t;
  typedef struct packed { k_t k; logic [5:0] v; } en_t;
  typedef rule_t pkg_alias_t;
endpackage
module ch (input logic [191:0] i, output logic [191:0] o);
  assign o = i;
endmodule
module dut (output logic [191:0] o);
  typedef pk::rule_t r_t;
  localparam r_t [1:0] P = '{'{idx: 0, lo: 'h1, hi: 2}, '{idx: 1, lo: 3, hi: 'd4}};
  ch c1 (.i(P), .o(o));
endmodule
