// the caller struct has a member of the read name with another type (packed cast through the argument)
package pk;
  typedef struct packed { logic [11:0] W; } src_s;
  typedef struct packed { logic [3:0] P; logic [7:0] W; } oth_s;
  typedef struct packed { int unsigned W; } dst_s;
  function automatic dst_s build(src_s c);
    dst_s r;
    r.W = c.W;
    return r;
  endfunction
  localparam oth_s SRC = '{P: 4'd1, W: 8'd9};
endpackage
module top #(parameter pk::dst_s CFG = pk::build(pk::SRC)) (output logic [CFG.W-1:0] o);
  assign o = '0;
endmodule
