class U;
  static function int lim(int a); return a + 8; endfunction
endclass
class D;
  rand int x;
  constraint c { x < U::lim(2); x > 0; }
endclass
module top(output int r);
  initial begin
    D d = new;
    void'(d.randomize());
    r = d.x;
  end
endmodule
