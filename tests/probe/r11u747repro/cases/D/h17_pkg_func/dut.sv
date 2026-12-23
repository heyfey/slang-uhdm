package q;
  parameter int QP = 4;
endpackage
package p;
  typedef int F;
  typedef enum {EA, EB} e_t;
  class b; endclass
  parameter int SO = 7;
  function void g(int file = SO); endfunction
  class s;

  endclass
endpackage
module top; endmodule
