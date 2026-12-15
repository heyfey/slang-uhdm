package q;
  parameter int QP = 4;
endpackage
package p;
  typedef int F;
  typedef enum {EA, EB} e_t;
  class b; endclass
  parameter real SO = 1.5;
  virtual class s;
    pure virtual function void rs(real file = SO);
  endclass
endpackage
module top; endmodule
