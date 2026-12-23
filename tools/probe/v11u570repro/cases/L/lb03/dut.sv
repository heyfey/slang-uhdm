// the caller struct's member name differs from the formal's struct member (packed cast through the argument)
package pk;
  typedef struct packed { logic [11:0] W; } src_s;
  typedef struct packed { logic [11:0] Q; } oth_s;
  typedef struct packed { int unsigned W; } dst_s;
  function automatic dst_s build(src_s c);
    dst_s r;
    r.W = c.W;
    return r;
  endfunction
  localparam oth_s SRC = '{Q: 12'd9};
endpackage
module top #(parameter pk::dst_s CFG = pk::build(pk::SRC)) (output logic [CFG.W-1:0] o);
  assign o = '0;
endmodule
