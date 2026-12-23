package q;
  localparam int P = 5;
endpackage
package t;
  class C;
    static function int f(); f = q::P; endfunction
  endclass
  function int g(); g = C::f(); endfunction
endpackage
module dut (output int a);
  assign a = t::g();
endmodule
