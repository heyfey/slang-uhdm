class derived extends missing_base;
  int y;
  function new();
    y = 1;
  endfunction
  function int get();
    return y;
  endfunction
endclass
class other;
  derived d;
endclass
module top;
  other o;
endmodule
