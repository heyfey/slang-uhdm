// § clsParentedPkgStructBinds790
// a package struct whose shared object (the pure virtual formal's element) a
// class written in the module parents; the importer copy's member part-select binds
package up;
  typedef struct {
    int kind;
    bit [63:0] data;
  } op_t;
  virtual class P;
    pure virtual function void order(ref op_t q[$]);
  endclass
  class M;
    P policy;
    extern task perform(ref op_t acc[$]);
    extern task f();
  endclass
  task M::perform(ref op_t acc[$]);
    if (policy != null)
      policy.order(acc);
  endtask
  task M::f();
    op_t acc[$];
    byte p[$];
    perform(acc);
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
