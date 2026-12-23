`include "t04_pkg.svh"
module leaf;
  import p::*;
  G#(byte_t) lb;
  H#(int, shortint) lh;
endmodule
module top;
  import p::*;
  G#(int) m;
  G#(byte_t) mb;
  G#(longint) ml;
  H#(int, shortint) mh;
  leaf u();
endmodule
