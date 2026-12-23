package p;
  typedef logic [7:0] byte_t;
  class G #(type T = int);
    T v;
  endclass
  class H #(type A = int, type B = byte);
    A a;
    B b;
  endclass
  typedef G#(int) gi_t;
  typedef G#(byte_t) gb_t;
  typedef H#(int, shortint) hh_t;
endpackage
