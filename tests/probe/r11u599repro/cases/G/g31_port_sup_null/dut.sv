class B;
  int r;
  function new(string n = "", B p = null); r = 1; endfunction
endclass
class D extends B;
  int x, y;
  function new(int c);
    super.new("top", null);
    x = 1;
  endfunction
endclass
module top;
  D o;
  initial o = new(1);
endmodule
