// nested member copy r.X.Y = c.X.Y
package pk;
  typedef struct packed { int unsigned Y; } in_s;
  typedef struct packed { in_s X; } src_s;
  typedef struct packed { in_s X; } dst_s;
  function automatic dst_s build(src_s c);
    dst_s r;
    r.X.Y = c.X.Y;
    return r;
  endfunction
  localparam src_s SRC = '{X: '{Y: 32'd8}};
endpackage
module top #(parameter pk::dst_s CFG = pk::build(pk::SRC)) (output logic [CFG.X.Y-1:0] o);
  assign o = '0;
endmodule
