// § timeLitScaled505 § timeLitModuleUnit505 (v11u505 attack: a package task with a delay and a comparison, called from a 1ps module)
`timescale 1ps/1fs
package pk;
  task automatic t(output bit a);
    if ($time > 2.5ns) a = 1;
    #1.5ns a = 0;
  endtask
endpackage
module top;
  bit a;
  initial pk::t(a);
endmodule
