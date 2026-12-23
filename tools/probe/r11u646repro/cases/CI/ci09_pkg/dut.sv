// residue of § callIntParamRead646 (tools/probe/r11u646repro/README.md)
package q;
  function automatic int f(); int a, b; a = 6; b = 2; return a - b; endfunction
  localparam int P = f();
endpackage
module dut(output [31:0] y);
  assign y = q::P + 1;
endmodule
