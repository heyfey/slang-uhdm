package up;
  class q #(type T=int, type U=int);
  endclass
  q#(int) pv = new;
endpackage
interface bus;
  import up::*;
endinterface
module top;
  bus b();
endmodule
