// derived class constructs a sibling with an argument that is a property
class B; int s = 2; endclass
class C extends B; function new(int v); s = v; endfunction endclass
class D extends B;
  int k = 3;
  B peer;
  function void mk();
    peer = C::new(k);
    peer = C::new(this.k + s);
  endfunction
endclass
module top();
  D d;
  initial begin d = new; d.mk(); end
endmodule
