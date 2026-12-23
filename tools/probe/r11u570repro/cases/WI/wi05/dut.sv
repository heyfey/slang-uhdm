// the shape of param_shadows_wildcard_import: an importer module shadows W
package p;
  localparam int unsigned N = 1024;
  localparam int unsigned W = $clog2(N);
endpackage
package q;
  import p::*;
  typedef logic [W-1:0] t;
endpackage
module top import p::*; import q::*; #(parameter int unsigned W = 9) (input t i, output t o);
  assign o = i;
endmodule
