// § elabCaSysCallRhsKeepsDef577 (residue of pass 577: tools/probe/r11u577repro/README.md)
typedef struct packed { logic v; logic [7:0] strb; } req_t;
// A select left-hand side with a system-call right-hand side.
module dut(input req_t a [3], input logic [1:0] k, output int w [2]);
  assign w[0] = $bits(a[k].strb);
  assign w[1] = 0;
endmodule
