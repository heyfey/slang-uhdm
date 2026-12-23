package wp;
  typedef struct packed { logic [2:0] f; logic g; } cell_t;
  typedef cell_t node_t;
endpackage

program prg (input logic [3:0] d);
  wp::node_t v;
  assign v = d;
endprogram
module dut (input logic [3:0] d);
  prg p (.d(d));
endmodule
