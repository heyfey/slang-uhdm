package p;
  class E;
  endclass
  class G #(type T = int);
    T v;
  endclass
  typedef G#(int) ge_t;
endpackage
