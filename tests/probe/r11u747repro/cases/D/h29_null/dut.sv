package q;
  parameter int QP = 4;
endpackage
package p;
  typedef int F;
  typedef enum {EA, EB} e_t;
  class b; endclass

  class s;
    virtual function void rs(b h = null); endfunction
  endclass
endpackage
module top; endmodule
