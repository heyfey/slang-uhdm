class sink_c;
  function void put(int x); endfunction
endclass
virtual class base;
  pure virtual function void v(int a, bit gate);
endclass
class c extends base;
  static sink_c s;
  static function void sf(int a, bit gate);
    if (gate) s.put(a);
  endfunction
  virtual function void v(int a, bit gate);
    int loc;
    if (gate) s.put(a); else s.put(loc);
  endfunction
  function new(int a, bit gate);
    if (gate) s.put(a);
  endfunction
endclass
module top;
  c o;
endmodule
