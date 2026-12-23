class U;
  static function int f(int a); return a + 1; endfunction
  static task t(output int o); o = 5; endtask
endclass
module top(output int r, output int q);
  initial begin
    fork
      r = U::f(1);
      U::t(q);
    join
  end
endmodule
