package q;
  localparam int P = 5;
endpackage
package t;
  function int f(); return $clog2(q::P); endfunction
endpackage
module dut (output int a);
  assign a = t::f();
endmodule
