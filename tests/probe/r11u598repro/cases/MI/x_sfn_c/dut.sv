package p;
class obj_c; int v; function int getv(); return v; endfunction endclass
class c;
  static int mm[obj_c][obj_c];
  static int qq[$][$];
  static int ss[string][string];
  static obj_c oa[int];
  static int r;
  static function void sink(int x); endfunction
  static function int f(obj_c a, obj_c b, int k, string sk, int j);
    int t;
    if (qq[j].size() == 0) r = 1;
    return 0;
  endfunction
endclass
endpackage
module top; endmodule
