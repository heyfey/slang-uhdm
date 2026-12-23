class C;
  extern static function int sf(int a);
  extern static task st(int a);
endclass
function int C::sf(int a); return a; endfunction
task C::st(int a); endtask
module top;
  int r;
  initial begin r = C::sf(1); C::st(2); end
endmodule
