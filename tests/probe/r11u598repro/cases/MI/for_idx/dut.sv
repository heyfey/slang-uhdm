package p;
class obj_c; int v; endclass
typedef struct {int x;} st_t;
class c;
  int mm[obj_c][obj_c];
  int m[obj_c];
  int qq[$][$];
  int q[$];
  int dd[][];
  int ss[string][string];
  int ii[int][int];
  obj_c oa[int];
  st_t sa[int];
  function void sink(int x); endfunction
  virtual function int f(obj_c a, obj_c b, int k, string sk, int j);
    int r;
    for (int i = 0; i < 2; i++) begin if (mm[a].exists(b)) r = 1; end
    return 0;
  endfunction
endclass
endpackage
module top; endmodule
