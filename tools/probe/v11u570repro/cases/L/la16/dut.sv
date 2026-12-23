// member read through a loop index is not a member read; member read in an if
package pk;
  typedef struct packed { int unsigned W; logic E; } src_s;
  typedef struct packed { int unsigned W; } dst_s;
  function automatic dst_s build(src_s c);
    dst_s r;
    if (c.E) r.W = c.W;
    else r.W = 32'd1;
    return r;
  endfunction
  localparam src_s SRC = '{W: 32'd5, E: 1'b1};
endpackage
module top #(parameter pk::dst_s CFG = pk::build(pk::SRC)) (output logic [CFG.W-1:0] o);
  assign o = '0;
endmodule
