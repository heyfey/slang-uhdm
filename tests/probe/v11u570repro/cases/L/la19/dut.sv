// read through a function result used in a localparam and a generate condition
package pk;
  typedef struct packed { int unsigned W; logic EN; } src_s;
  typedef struct packed { int unsigned W; logic EN; } dst_s;
  function automatic dst_s build(src_s c);
    dst_s r;
    r.W = c.W;
    r.EN = c.EN;
    return r;
  endfunction
  localparam src_s SRC = '{W: 32'd3, EN: 1'b1};
endpackage
module top (output logic [2:0] o);
  localparam pk::dst_s CFG = pk::build(pk::SRC);
  if (CFG.EN) begin : g
    assign o = '0;
  end
endmodule
