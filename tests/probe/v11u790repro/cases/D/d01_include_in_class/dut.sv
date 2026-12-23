// § clsDeclByQualName790v
// the struct declared in class Eng through an `include of another file (its location is the
// header's, outside the class's span): golden leaves the member part-select unbound, as for
// a struct written in the class body (d03)
package lib;
  class Eng;
`include "rec.svh"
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
