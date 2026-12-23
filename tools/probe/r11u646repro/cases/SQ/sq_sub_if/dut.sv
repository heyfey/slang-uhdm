// residue of § seqCompoundRetKind646 (tools/probe/r11u646repro/README.md)
module dut(output [31:0] y);
  function automatic int f(); int a, b; a = 6; b = 2; if (b > 1) a -= b; return a; endfunction
  localparam int P = f();
endmodule
