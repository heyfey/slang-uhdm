package cfgpkg;
  localparam struct packed { int unsigned width; int unsigned depth; } BASE = '{width: 12, depth: 9};
  localparam struct packed { int unsigned width; int unsigned depth; } DER = '{width: BASE.width, depth: 4};
endpackage
module top(output logic [31:0] o);
  assign o = cfgpkg::DER.depth;
endmodule
