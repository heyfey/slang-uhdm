// packed array member
package pk;
  typedef struct packed { logic [1:0][7:0] V; int unsigned W; } src_s;
  typedef struct packed { logic [1:0][7:0] V; int unsigned W; } dst_s;
  function automatic dst_s build(src_s c);
    dst_s r;
    r.V = c.V;
    r.W = c.W;
    return r;
  endfunction
  localparam src_s SRC = '{V: 16'h0102, W: 32'd4};
endpackage
module top #(parameter pk::dst_s CFG = pk::build(pk::SRC)) (output logic [CFG.W-1:0] o);
  assign o = '0;
endmodule
