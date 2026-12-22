// § clsParentedPkgStructBinds790
// pair of a02: the struct declared IN a class (law 478's abstention holds: unbound)
package up;
  class M;
    typedef struct {
      int kind;
      bit [63:0] data;
    } op_t;
    extern task f();
  endclass
  task M::f();
    op_t acc[$];
    byte p[$];
    foreach (acc[i0])
      for (int i1 = 0; i1 < 2; i1++)
        p.push_back(acc[i0].data[i1*8+:8]);
  endtask
endpackage
package b;
  import up::*;
endpackage
module top;
  import b::*;
  class T;
    int x;
  endclass
  T t;
endmodule
