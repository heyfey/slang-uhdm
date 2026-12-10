package wp;
  typedef struct packed { logic [2:0] f; logic g; } cell_t;
  typedef cell_t node_t;
endpackage

module child (input logic [3:0] i, output logic [3:0] o);
  wp::node_t v;
  assign v = i;
  assign o = v;
endmodule
module dut (input logic [3:0] d, output logic [3:0] q);
  if (1) begin : g
    child u (.i(d), .o(q));
  end else begin : h
    assign q = d;
  end
endmodule
