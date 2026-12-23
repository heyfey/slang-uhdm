// signed source member into unsigned destination, signed literal element
package pk;
  typedef struct packed { int S; } src_s;
  typedef struct packed { int unsigned W; } dst_s;
  function automatic dst_s build(src_s c);
    dst_s r;
    r.W = c.S;
    return r;
  endfunction
  localparam src_s SRC = '{S: 7};
endpackage
module top #(parameter pk::dst_s CFG = pk::build(pk::SRC)) (output logic [CFG.W-1:0] o);
  assign o = '0;
endmodule
