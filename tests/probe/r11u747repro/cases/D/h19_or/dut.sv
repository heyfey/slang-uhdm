package q;
  parameter int QP = 4;
endpackage
package p;
  typedef int F;
  typedef enum {EA, EB} e_t;
  class b; endclass
  parameter int SO = 7; parameter int F2 = 8;
  class s;
    virtual function void rs(int file = SO | F2); endfunction
  endclass
endpackage
module top; endmodule
