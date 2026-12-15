package q;
  parameter int QP = 4;
endpackage
package p;
  typedef int F;
  typedef enum {EA, EB} e_t;
  class b; endclass

  class s;
    const static int CC = 3;
    virtual function void rs(int file = CC); endfunction
  endclass
endpackage
module top; endmodule
