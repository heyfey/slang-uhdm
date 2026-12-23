class R;
  extern static function int g(int a = 5);
endclass
function int R::g(int a); return a; endfunction
module dut(output int o);
  initial o = R::g();
endmodule
