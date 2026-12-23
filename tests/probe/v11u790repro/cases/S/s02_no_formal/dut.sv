// § clsParentedPkgStructBinds790
// no pure virtual formal at all: a class in the module still parents the package
// struct's object, and golden binds the importer copy's member part-select
package lib;
  typedef struct {
    int kind;
    bit [63:0] payload;
  } rec_t;
  class Eng;
    extern task f();
  endclass
  task Eng::f();
    rec_t acc[$];
    byte p[$];
    foreach (acc[i0])
      for (int i1 = 0; i1 < 2; i1++)
        p.push_back(acc[i0].payload[i1*8+:8]);
  endtask
endpackage
package user;
  import lib::*;
endpackage
module top;
  import user::*;
  class Loc;
    int x;
  endclass
  Loc t;
endmodule
