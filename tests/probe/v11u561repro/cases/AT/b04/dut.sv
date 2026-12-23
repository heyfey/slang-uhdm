// an actual that is this, a class-typed formal; the call in an interface class method
class B; int s = 2; endclass
class C extends B; B up; function new(B u); up = u; endfunction endclass
class D extends B;
  B kid;
  function void mk(); kid = C::new(this); endfunction
endclass
interface ifc;
  class E extends B;
    B q;
    function void mk(); q = C::new(null); endfunction
  endclass
  E e;
  initial begin e = new; e.mk(); end
endinterface
module top();
  ifc u();
  D d;
  initial begin d = new; d.mk(); end
endmodule
