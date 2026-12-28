// § litOpArgBare850: the same actual of a package function is bare
package p;
  function automatic logic [7:0] f(logic [7:0] x); return x; endfunction
endpackage
module dut (input logic [7:0] a, output logic [7:0] y);
  assign y = p::f(2 ** 3);
endmodule
