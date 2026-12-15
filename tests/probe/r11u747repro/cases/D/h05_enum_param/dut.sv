package q;
  parameter int QP = 4;
endpackage
package p;
  typedef int F;
  typedef enum {EA, EB} e_t;
  class b; endclass
  parameter e_t SO = EB;
  virtual class s;
    pure virtual function void rs(e_t file = SO);
  endclass
endpackage
module top; endmodule
