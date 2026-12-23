package wp;
  typedef struct packed { logic [2:0] f; logic g; } cell_t;
  typedef cell_t node_t;
endpackage

module dut (input logic [3:0] d, output logic [3:0] q);
  wp::node_t arr [2];
  assign arr[0] = d;
  assign arr[1] = d;
  assign q = arr[1];
endmodule
