package q;
  parameter int QP = 4;
endpackage
package p;
  typedef int F;
  typedef enum {EA, EB} e_t;
  class b; endclass
  parameter int SO = 7;
  class s;
    virtual function void rs(int a, int file = SO); endfunction
  endclass
endpackage
module top; endmodule
