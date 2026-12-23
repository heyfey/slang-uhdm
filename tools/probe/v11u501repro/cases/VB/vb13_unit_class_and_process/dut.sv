class U;
  static function int f(int a); return a + 1; endfunction
endclass
class W;
  int v;
  process pr;
  task run();
    pr = process::self();
    v = U::f(2);
  endtask
endclass
module top;
  initial begin
    W w = new;
    w.run();
  end
endmodule
