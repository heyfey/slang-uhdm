package p;
  parameter logic [7:0] A = 8'h5;
endpackage
import p::*;
class k1;
  logic [7:0] x;
  function void f();
    x = A;
  endfunction
endclass
module top;
endmodule
