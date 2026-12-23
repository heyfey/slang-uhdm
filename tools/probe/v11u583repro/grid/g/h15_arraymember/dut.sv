package cfgpkg;
  typedef struct packed { logic [3:0][7:0] lanes; int unsigned depth; } geom_t;
  localparam geom_t BASE = '{lanes: 32'h01020304, depth: 9};
  localparam geom_t DER = '{lanes: 32'h0, depth: BASE.lanes[1]};
endpackage
module top(output logic [31:0] o);
  assign o = cfgpkg::DER.depth;
endmodule
