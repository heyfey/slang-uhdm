// caller parameter typed with a module re-typedef of the package struct
package pk;
  typedef struct packed { int unsigned W; } src_s;
  typedef struct packed { int unsigned W; } dst_s;
  function automatic dst_s build(src_s c);
    dst_s r;
    r.W = c.W;
    return r;
  endfunction
endpackage
module top #(parameter pk::src_s SRC = '{W: 32'd16},
             parameter pk::dst_s CFG = pk::build(SRC)) (output logic [CFG.W-1:0] o);
  typedef pk::src_s loc_s;
  assign o = '0;
endmodule
