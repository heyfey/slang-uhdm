// member of packed union type
package pk;
  typedef union packed { logic [15:0] h; shortint s; } u_t;
  typedef struct packed { u_t U; int unsigned W; } src_s;
  typedef struct packed { u_t U; int unsigned W; } dst_s;
  function automatic dst_s build(src_s c);
    dst_s r;
    r.U = c.U;
    r.W = c.W;
    return r;
  endfunction
  localparam src_s SRC = '{U: 16'h0003, W: 32'd4};
endpackage
module top #(parameter pk::dst_s CFG = pk::build(pk::SRC)) (output logic [CFG.W-1:0] o);
  assign o = '0;
endmodule
