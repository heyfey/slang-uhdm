package q;
  parameter int QP = 4;
endpackage
package p;
  typedef int F;
  typedef enum {EA, EB} e_t;
  class b; endclass
  parameter string SO = "x";
  virtual class s;
    pure virtual function void rs(string file = SO);
  endclass
endpackage
module top; endmodule
