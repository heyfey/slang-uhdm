class B;
  int r;
  function new(int a = 0); r = a; endfunction
endclass
class D extends B;
  int x, y;
  string s;
  int qq[$];
  function new();
    s = "a";
    qq.push_back(1);
    y = 2;
  endfunction
endclass
module top;
  D o;
  initial o = new;
endmodule
