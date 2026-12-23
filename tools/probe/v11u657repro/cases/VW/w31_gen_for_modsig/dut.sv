package wp;
  typedef struct packed { logic [2:0] f; logic g; } cell_t;
  typedef cell_t node_t;
endpackage

module dut (input logic [3:0] d, output logic [3:0] q);
  wp::node_t v [1];
  wp::node_t s;
  for (genvar k = 0; k < 1; k++) begin : lp
    if (k == 0) begin : first
      assign s = d;
    end
  end
  assign q = s;
endmodule
