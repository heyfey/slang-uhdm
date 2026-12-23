// cast-pattern actual
package pk;
  typedef struct packed { int unsigned W; } src_s;
  typedef struct packed { int unsigned W; } dst_s;
  function automatic dst_s build(src_s c);
    dst_s r;
    r.W = c.W;
    return r;
  endfunction
endpackage
module top #(parameter pk::dst_s CFG = pk::build(pk::src_s'('{W: 32'd6}))) (output logic [CFG.W-1:0] o);
  assign o = '0;
endmodule
