// function in an interface's package-qualified caller, used in an interface parameter
package pk;
  typedef struct packed { int unsigned W; } src_s;
  typedef struct packed { int unsigned W; } dst_s;
  function automatic dst_s build(src_s c);
    dst_s r;
    r.W = c.W;
    return r;
  endfunction
  localparam src_s SRC = '{W: 32'd3};
endpackage
interface ifc #(parameter pk::dst_s CFG = pk::build(pk::SRC));
  logic [CFG.W-1:0] d;
endinterface
module top (input logic [2:0] i);
  ifc u ();
  assign u.d = i;
endmodule
