// source struct in another package than the function
package pa;
  typedef struct packed { int unsigned W; } src_s;
  localparam src_s SRC = '{W: 32'd7};
endpackage
package pk;
  typedef struct packed { int unsigned W; } dst_s;
  function automatic dst_s build(pa::src_s c);
    dst_s r;
    r.W = c.W;
    return r;
  endfunction
endpackage
module top #(parameter pk::dst_s CFG = pk::build(pa::SRC)) (output logic [CFG.W-1:0] o);
  assign o = '0;
endmodule
