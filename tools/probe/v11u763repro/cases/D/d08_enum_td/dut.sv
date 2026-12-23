package up;
  class rt;
    typedef enum int {E0, E1} e_t;
  endclass
  rt::e_t ev;
endpackage
package ap;
  import up::*;
  int x;
endpackage
module top;
  int y;
  initial y = ap::x;
endmodule
