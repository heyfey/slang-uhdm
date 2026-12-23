package up;
  class q #(type T=int, type U=int);
    q#(T, U) next;
  endclass
endpackage
interface ifc;
  import up::*;
  q#(int) x;
endinterface
module top;
  ifc i();
endmodule
