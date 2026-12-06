package p;
class obj_c; int v; function int getv(); return v; endfunction endclass
class c;
  int mm[obj_c][obj_c];
  int qq[$][$];
  int ss[string][string];
  obj_c oa[int];
  int r;
  function void sink(int x); endfunction
  function int sink2(int x); return x; endfunction
  extern virtual function int f(obj_c a, obj_c b, int k, string sk, int j);
endclass
function int c::f(obj_c a, obj_c b, int k, string sk, int j);
    int t;
    sink(qq[j].size());
    return 0;
  endfunction
endpackage
module top; endmodule
