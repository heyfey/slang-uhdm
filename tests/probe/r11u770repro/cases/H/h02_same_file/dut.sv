package p;
  class G #(type T = int);
    T v;
  endclass
  typedef G#(int) gi_t;
endpackage
module top;
  import p::*;
  G#(int) m;
endmodule
