// class declared inside the module, static factory inside the class
module top();
  class C;
    int s;
    function new(int v); s = v; endfunction
    static function C make(int v);
      C c;
      c = C::new(v);
      return c;
    endfunction
  endclass
  C o, p;
  initial begin
    o = C::new(3);
    p = C::make(4);
    $display(o.s, p.s);
  end
endmodule
