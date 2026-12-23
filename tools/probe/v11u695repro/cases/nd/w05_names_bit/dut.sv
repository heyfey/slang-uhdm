package defs;
  typedef bit [3:0] nib_t;
  typedef nib_t [3:0] word_t;
endpackage
module top (input bit [15:0] din, output bit [15:0] dout);
  defs::word_t w;
  assign w = din;
  assign dout = w;
endmodule
