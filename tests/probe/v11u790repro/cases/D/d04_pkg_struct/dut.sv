// § clsParentedPkgStructBinds790
// minimal pair of d03: the same struct written in the package (same lines, same
// indentation): golden binds the importer copy's member part-select
package lib;
    typedef struct {
      int kind;
      bit [31:0] payload;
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
