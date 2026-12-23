package q;
  localparam int P = 5;
endpackage
package t;
  function int f(int b);
    if (b > q::P) f = 1; else f = 0;
  endfunction
endpackage
module dut (output int a);
  assign a = 1;
endmodule
