// called from a parameter override
package pk;
  typedef struct packed { int unsigned W; } src_s;
  typedef struct packed { int unsigned W; } dst_s;
  function automatic dst_s build(src_s c);
    dst_s r;
    r.W = c.W;
    return r;
  endfunction
  localparam src_s SRC = '{W: 32'd10};
endpackage
module m #(parameter pk::dst_s CFG = '{W: 32'd1}) (output logic [CFG.W-1:0] o);
  assign o = '0;
endmodule
module top (output logic [9:0] o);
  m #(.CFG(pk::build(pk::SRC))) u (.o);
endmodule
