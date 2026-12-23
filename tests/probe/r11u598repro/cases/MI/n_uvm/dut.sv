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
  virtual function int f(obj_c a, obj_c b, int k, string sk, int j);
    int t;
    if (!mm.exists(a)) r = 0;
    else if (!mm[a].exists(b)) r = 1;
    else r = mm[a][b];
    return 0;
  endfunction
endclass
endpackage
module top; endmodule
