class c;
  static bit gate;
  static function void f(int a);
    if (gate) if (a > 0) gate = 0;
  endfunction
endclass
module top; endmodule
