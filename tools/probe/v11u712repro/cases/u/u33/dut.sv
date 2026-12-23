package q;
  localparam int P = 5;
endpackage
module dut (output int a);
  class C;
    static function int f(); f = q::P; endfunction
  endclass
  assign a = C::f();
endmodule
