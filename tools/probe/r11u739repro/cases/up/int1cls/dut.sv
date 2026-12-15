package p;
  parameter int A = 5;
  class C;
    function int get();
      return A;
    endfunction
  endclass
endpackage
import p::*;
module top;
endmodule
