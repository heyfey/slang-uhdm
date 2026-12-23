class obj_c; int v; function int getv(); return v; endfunction endclass
interface ifc;
  int mm[obj_c][obj_c];
  int qq[$][$];
  int ss[string][string];
  obj_c oa[int];
  int r;
  function automatic void sink(int x); endfunction
  function automatic int sink2(int x); return x; endfunction
  function automatic int f(obj_c a, obj_c b, int k, string sk, int j);
    int t;
    sink(qq[j].size());
    return 0;
  endfunction
endinterface
module top; endmodule
