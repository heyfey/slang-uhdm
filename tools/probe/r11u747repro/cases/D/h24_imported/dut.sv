package q;
  parameter int QP = 4;
endpackage
package p;
  typedef int F;
  typedef enum {EA, EB} e_t;
  class b; endclass
  import q::*;
  class s;
    virtual function void rs(int file = QP); endfunction
  endclass
endpackage
module top; endmodule
