package q;
  parameter int QP = 4;
endpackage
package p;
  typedef int F;
  typedef enum {EA, EB} e_t;
  class b; endclass
  parameter logic [3:0] SO = 7;
  class s;
    virtual function void rs(logic [7:0] file = {SO, SO}); endfunction
  endclass
endpackage
module top; endmodule
