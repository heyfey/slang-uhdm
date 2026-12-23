class D;
  int x, y;
  function new();
    x = 1;
    y = 2;
  endfunction
endclass
module top;
  D o;
  initial o = new;
endmodule
