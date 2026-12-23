package pk;
  typedef enum logic [1:0] { K0, K1, K2 } k_t;
  typedef struct packed { int unsigned idx; logic [31:0] lo; logic [31:0] hi; } rule_t;
  typedef struct packed { logic f; logic [6:0] g; } small_t;
  typedef struct packed { k_t k; logic [5:0] v; } en_t;
  typedef rule_t pkg_alias_t;
endpackage
module ch (input logic [383:0] i, output logic [383:0] o);
  assign o = i;
endmodule
module dut (output logic [383:0] o);
  typedef pk::rule_t r_t;
  localparam r_t [1:0][1:0] P = '{'{'{idx: 32'd0, lo: 32'd1, hi: 32'd2}, '{idx: 32'd1, lo: 32'd3, hi: 32'd4}}, '{'{idx: 32'd2, lo: 32'd5, hi: 32'd6}, '{idx: 32'd3, lo: 32'd7, hi: 32'd8}}};
  ch c1 (.i(P), .o(o));
endmodule
