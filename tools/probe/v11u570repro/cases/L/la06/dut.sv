// arithmetic on the read r.X = c.X + 1
package pk;
  typedef struct packed { int unsigned W; } src_s;
  typedef struct packed { int unsigned W; } dst_s;
  function automatic dst_s build(src_s c);
    dst_s r;
    r.W = c.W + 1;
    return r;
  endfunction
  localparam src_s SRC = '{W: 32'd12};
endpackage
module top #(parameter pk::dst_s CFG = pk::build(pk::SRC)) (output logic [CFG.W-1:0] o);
  assign o = '0;
endmodule
