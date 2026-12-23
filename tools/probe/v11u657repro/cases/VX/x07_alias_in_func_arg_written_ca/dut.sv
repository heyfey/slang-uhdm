package wp;
  typedef struct packed { logic [2:0] f; logic g; } cell_t;
  typedef cell_t node_t;
endpackage

module dut (input logic [3:0] d, output logic [3:0] q);
  function automatic wp::node_t f(input wp::node_t a); return a; endfunction
  wp::node_t v;
  assign v = f(d);
  assign q = v;
endmodule
