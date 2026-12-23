package p;
  typedef enum bit [1:0] {RED, GREEN, BLUE} col_t;
endpackage
interface ifc;
  function automatic int f();
    int k2 = p::GREEN;
    return k2;
  endfunction
endinterface
module top;
  ifc i();
endmodule
