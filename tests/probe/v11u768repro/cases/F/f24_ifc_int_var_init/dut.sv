package p;
  typedef enum bit [1:0] {RED, GREEN, BLUE} col_t;
endpackage
interface ifc;
  int k2 = p::GREEN;
endinterface
module top;
  ifc i();
endmodule
