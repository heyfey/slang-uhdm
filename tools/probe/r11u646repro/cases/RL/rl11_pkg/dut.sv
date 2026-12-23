// residue of § typedParamRetLitSize646 (tools/probe/r11u646repro/README.md)
package p;
  function automatic int f(); int a, b; a = 1; b = 2; return b; endfunction
  localparam int P = f();
endpackage
module dut(output [31:0] y);
  assign y = p::P;
endmodule
