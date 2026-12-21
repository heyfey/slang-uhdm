package p;
  typedef enum bit [1:0] {RED, GREEN, BLUE} col_t;
endpackage
interface ifc;
  logic [3:0] v4;
  wire w;
  assign w = v4[p::GREEN];
endinterface
module top;
  ifc i();
endmodule
