// § clsDeclByQualName790v
// pair of d01: the same header `included into the PACKAGE: golden binds the member
// part-select in the importer copy (a class in the module parents the struct's object)
package lib;
`include "rec.svh"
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
