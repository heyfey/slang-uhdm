package wp;
  typedef struct packed { logic [2:0] f; logic g; } cell_t;
  typedef cell_t node_t;
endpackage

module dut (inout wire wp::node_t io, input logic en, input logic [3:0] d);
  assign io = en ? d : 'z;
endmodule
