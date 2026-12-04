// two callers of one builder with two source parameters
package pk;
  typedef struct packed { int unsigned W; } src_s;
  typedef struct packed { int unsigned W; } dst_s;
  function automatic dst_s build(src_s c);
    dst_s r;
    r.W = c.W;
    return r;
  endfunction
  localparam src_s S1 = '{W: 32'd4};
  localparam src_s S2 = '{W: 32'd6};
endpackage
module m1 #(parameter pk::dst_s CFG = pk::build(pk::S1)) (output logic [CFG.W-1:0] o);
  assign o = '0;
endmodule
module m2 #(parameter pk::dst_s CFG = pk::build(pk::S2)) (output logic [CFG.W-1:0] o);
  assign o = '0;
endmodule
module top (output logic [3:0] a, output logic [5:0] b);
  m1 u1 (.o(a));
  m2 u2 (.o(b));
endmodule
