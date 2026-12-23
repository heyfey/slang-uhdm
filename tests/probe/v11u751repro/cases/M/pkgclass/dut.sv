`define PC(n) class n; function int g(); return 1; endfunction endclass
package p;
  class a1; function int g(); return 0; endfunction endclass
  `PC(a2)
  class a3; function int g(); return 3; endfunction endclass
endpackage
module top; endmodule
