package q;
  localparam int P = 5;
endpackage
package t;
  function int f();
    int v = q::P;
    f = v;
  endfunction
endpackage
module dut (output int a);
  assign a = t::f();
endmodule
