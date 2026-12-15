package q;
  parameter int QP = 4;
endpackage
package p;
  typedef int F;
  typedef enum {EA, EB} e_t;
  class b; endclass
  parameter int SO = 7;
  class s;
    extern function void rs(int file = SO);
  endclass
  function void s::rs(int file = SO); endfunction
  class s2;
  endclass
endpackage
module top; endmodule
