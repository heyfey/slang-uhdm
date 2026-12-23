// array element, this. member, inside a constructor
class B; int s = 2; endclass
class C extends B; function new(int v); s = v; endfunction endclass
class F;
  B arr[2];
  B m;
  function new(int k);
    arr[0] = C::new(k);
    this.m = C::new(k + 1);
    arr[1] = C::new(.v(k));
  endfunction
endclass
module top();
  F f;
  initial begin f = new(4); $display(f.m.s); end
endmodule
