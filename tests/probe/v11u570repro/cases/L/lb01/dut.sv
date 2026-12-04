// caller parameter declared with a package alias of the source struct
package pk;
  typedef struct packed { logic [11:0] W; } src_s;
  typedef src_s alias_s;
  typedef struct packed { int unsigned W; } dst_s;
  function automatic dst_s build(src_s c);
    dst_s r;
    r.W = c.W;
    return r;
  endfunction
  localparam alias_s SRC = '{W: 12'd9};
endpackage
module top #(parameter pk::dst_s CFG = pk::build(pk::SRC)) (output logic [CFG.W-1:0] o);
  assign o = '0;
endmodule
