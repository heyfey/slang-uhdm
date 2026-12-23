package p;
class b;
  int idx;
  int qq[$][$];
  int cur;
  function new(int a = 0); idx = a; endfunction
endclass
class c extends b;
  int r;
  virtual function int f(int j, int k);
    for (int i = 0; i < 2; i++) begin int cur; cur++; end
    return 0;
  endfunction
endclass
endpackage
module top; endmodule
