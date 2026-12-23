// § elabCaSysCallRhsKeepsDef577 (residue of pass 577: tools/probe/r11u577repro/README.md)
typedef struct packed { logic v; logic [7:0] strb; } req_t;
// The system call inside an operation (the clone arm).
module dut(input req_t a [3], input logic [1:0] k, output int w);
  assign w = $bits(a[k].strb) + 1;
endmodule
