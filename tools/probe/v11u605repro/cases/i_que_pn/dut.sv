package p;
  typedef enum {E0, E1, E2} e_t;
  typedef struct { int size; } st_t;
  class C; function int get(); return 1; endfunction function void go(); endfunction endclass
  function automatic int f(); int n; int k; int rv[$];
    n = rv.size;
    return n;
  endfunction
endpackage
package imp1;
  import p::f;
endpackage
module top;
endmodule
