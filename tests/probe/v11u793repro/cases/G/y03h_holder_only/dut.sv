package up;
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
  holder #(bit) h;
endmodule
