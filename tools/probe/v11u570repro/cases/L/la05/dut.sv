// whole copy r = c
package pk;
  typedef struct packed { int unsigned W; } src_s;
  function automatic src_s build(src_s c);
    src_s r;
    r = c;
    return r;
  endfunction
  localparam src_s SRC = '{W: 32'd12};
endpackage
module top #(parameter pk::src_s CFG = pk::build(pk::SRC)) (output logic [CFG.W-1:0] o);
  assign o = '0;
endmodule
