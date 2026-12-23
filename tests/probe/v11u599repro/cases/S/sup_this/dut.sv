class B;
  B p;
  function new(B q = null); p = q; endfunction
endclass
class D extends B;
  int y;
  function new();
    super.new(this);
    y = 2;
  endfunction
endclass
module top;
  D o;
  initial o = new;
endmodule
