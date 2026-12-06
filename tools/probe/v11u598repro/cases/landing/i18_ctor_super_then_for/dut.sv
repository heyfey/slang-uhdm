package p;
class b;
  int idx;
  int qq[$][$];
  int cur;
  function new(int a = 0); idx = a; endfunction
endclass
class c extends b;
  int r;
  function new();
    super.new();
    for (int i = 0; i < 2; i++) begin int kk; kk++; end
  endfunction
endclass
endpackage
module top; endmodule
