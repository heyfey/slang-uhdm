// § timeLitScaled505 § timeLitModuleUnit505 (v11u505 attack: class properties initialised with time literals, class in a 1ps module and in a package)
`timescale 1ps/1fs
package pk;
  class D;
    time t = 2.5ns;
    realtime r = 1.5ns;
  endclass
endpackage
module top;
  class C;
    time t = 2.5ns;
    time u = 9200s;
  endclass
  C c = new;
  pk::D d = new;
endmodule
