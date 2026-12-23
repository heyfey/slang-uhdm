// clsDeclByQualName790v, residue (CMP_FAIL on other causes, base and verified alike; Surelog's
// elaborated view: UH0725 on the member part-select):
// the struct declared in class Eng, reached as Eng::rec_t through another class's pure virtual
// formal; its object carries the class's PACKAGE as instance, its name is plain: golden leaves
// the member part-select unbound and so does ours (a location or instance test would bind it)
package lib;
  typedef class Pol;
  class Eng;
  typedef struct {
    int kind;
    bit [63:0] payload;
  } rec_t;
    Pol pol;
    extern task perform(ref rec_t acc[$]);
    extern task f();
  endclass
  virtual class Pol;
    pure virtual function void order(ref Eng::rec_t q[$]);
  endclass
  task Eng::perform(ref rec_t acc[$]);
    if (pol != null)
      pol.order(acc);
  endtask
  task Eng::f();
    rec_t acc[$];
    byte p[$];
    perform(acc);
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
