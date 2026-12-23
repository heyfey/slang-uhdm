package p;
  class E;
  endclass
  class G #(type T = int);
    T v;
  endclass
  typedef G#(E) ge_t;
endpackage
class E2;
endclass
class G2 #(type T = int);
  T v;
endclass
typedef G2#(E2) ge2_t;
