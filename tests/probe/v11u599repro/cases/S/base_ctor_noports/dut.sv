class B;
  int r, s;
  function new();
    r = 1;
    s = 2;
  endfunction
endclass
class D extends B;
  function new();
    super.new();
  endfunction
endclass
module top;
  D o;
  initial o = new;
endmodule
