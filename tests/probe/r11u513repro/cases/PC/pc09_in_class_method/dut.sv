class C;
  localparam int K = 3;
  static function int f(int a); return a + K; endfunction
endclass
class D;
  int v;
  task body(); v = C::f(5); endtask
endclass
module top;
  D d;
  initial begin d = new(); d.body(); end
endmodule
