// § timeLitScaled505 § timeLitModuleUnit505 (v11u505 attack: one macro expanded in a package function and in a 1ps module)
`timescale 1ps/1fs
`define D 7.5ns
package pk;
  function automatic time f(); return `D; endfunction
endpackage
module top;
  logic a;
  initial begin
    if ($time > `D) a = 1;
    if (pk::f() > `D) a = 0;
  end
endmodule
