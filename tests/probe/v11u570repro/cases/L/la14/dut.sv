// function declared in the module, caller is a module parameter default
package pk;
  typedef struct packed { int unsigned W; } src_s;
  typedef struct packed { int unsigned W; } dst_s;
  localparam src_s SRC = '{W: 32'd9};
endpackage
module top #(parameter pk::dst_s CFG = build(pk::SRC)) (output logic [CFG.W-1:0] o);
  function automatic pk::dst_s build(pk::src_s c);
    pk::dst_s r;
    r.W = c.W;
    return r;
  endfunction
  assign o = '0;
endmodule
