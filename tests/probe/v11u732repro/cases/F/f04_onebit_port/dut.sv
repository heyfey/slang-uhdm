package pk;
  typedef enum logic [1:0] { K0, K1, K2 } k_t;
  typedef struct packed { int unsigned idx; logic [31:0] lo; logic [31:0] hi; } rule_t;
  typedef struct packed { logic f; logic [6:0] g; } small_t;
  typedef struct packed { k_t k; logic [5:0] v; } en_t;
  typedef rule_t pkg_alias_t;
endpackage
module ch (input logic [15:0] i, output logic [15:0] o);
  assign o = i;
endmodule
module dut (output logic [15:0] o);
  typedef pk::small_t r_t;
  localparam r_t [1:0] P = '{'{f: 1'b1, g: 7'd5}, '{f: 1'b0, g: 7'd9}};
  ch c1 (.i(P), .o(o));
endmodule
