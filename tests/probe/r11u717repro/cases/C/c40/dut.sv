typedef struct packed { logic [31:0] addr; logic v; } s_t;
module top #(parameter int unsigned DW = 64) (input s_t r, output logic [31:0] o);
  localparam int unsigned SW = DW / 8;
  always_comb o = r.addr[$clog2(SW):0];
endmodule
