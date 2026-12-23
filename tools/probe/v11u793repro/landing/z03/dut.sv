package up;
  typedef class b;
  class node #(type T = int, int N = 2);
    T val;
    node #(T, N) nxt;
    node #(T, N) kids [N];
  endclass
  class a #(type T = int);
    typedef b #(T) other_t;
    other_t peer;
  endclass
  class b #(type T = int);
    a #(T) back;
  endclass
  class plain #(type T = int);
    T x;
  endclass
  class holder #(type T = int);
    plain #(T) p;
    plain #(plain #(T)) pp;
  endclass
endpackage
module top;
  import up::*;
  node #(byte, 3) n;
  a #(int) aa;
  holder #(bit) h;
  initial n = new;
endmodule
