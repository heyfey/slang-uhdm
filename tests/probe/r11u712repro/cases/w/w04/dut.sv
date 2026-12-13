package q;
  localparam int P = 5;
endpackage
package t;
  function int f(int b);
    f = q::P + b;
  endfunction
endpackage
module dut (output int a);
  assign a = 1;
endmodule
