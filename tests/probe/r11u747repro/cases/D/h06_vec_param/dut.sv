package q;
  parameter int QP = 4;
endpackage
package p;
  typedef int F;
  typedef enum {EA, EB} e_t;
  class b; endclass
  parameter logic [7:0] SO = 8'h3;
  virtual class s;
    pure virtual function void rs(logic [7:0] file = SO);
  endclass
endpackage
module top; endmodule
