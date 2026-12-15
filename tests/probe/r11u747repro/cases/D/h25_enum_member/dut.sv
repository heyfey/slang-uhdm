package q;
  parameter int QP = 4;
endpackage
package p;
  typedef int F;
  typedef enum {EA, EB} e_t;
  class b; endclass

  class s;
    virtual function void rs(e_t file = EB); endfunction
  endclass
endpackage
module top; endmodule
