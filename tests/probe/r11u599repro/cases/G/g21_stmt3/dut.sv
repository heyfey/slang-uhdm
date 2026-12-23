class D;
  int x, y, z;
  function new();
    x = 1;
    y = 2;
    z = 3;
  endfunction
endclass
module top;
  D o;
  initial o = new;
endmodule
