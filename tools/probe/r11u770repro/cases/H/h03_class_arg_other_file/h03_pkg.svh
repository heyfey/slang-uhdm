package p;
  class E;
  endclass
  class G #(type T = int);
    T v;
  endclass
  typedef G#(E) ge_t;
endpackage
