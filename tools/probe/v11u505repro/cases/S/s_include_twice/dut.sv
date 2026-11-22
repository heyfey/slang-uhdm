// § timeLitScaled505 § timeLitModuleUnit505 (v11u505 attack: one include file expanded in a package function and in a 1ps module function)
`timescale 1ps/1fs
package pk;
  function automatic time f();
`include "r.svh"
  endfunction
endpackage
module top;
  function automatic time g();
`include "r.svh"
  endfunction
  logic a;
  initial if (g() > pk::f()) a = 1;
endmodule
