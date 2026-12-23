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
    if (qq[r].size() == 0) r = 1;
  endfunction
endclass
endpackage
module top; endmodule
