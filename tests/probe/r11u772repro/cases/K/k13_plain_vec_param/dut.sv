package p;
  parameter bit [3:0] A = (1<<1);
  parameter bit [3:0] E = (1<<2);
  parameter bit [3:0] B = E+2;
endpackage
import p::*;
module top;
  function void m(bit [3:0] x);
    case (x)
      A: $display("a");
      B: $display("b");
    endcase
  endfunction
  initial m(1);
endmodule
