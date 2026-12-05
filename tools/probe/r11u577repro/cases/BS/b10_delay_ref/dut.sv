// § elabCaSysCallRhsKeepsDef577 (residue of pass 577: tools/probe/r11u577repro/README.md)
typedef struct packed { logic v; logic [7:0] strb; } req_t;
// A delay written as a parameter name (writeCont_assign clones on that).
module dut #(parameter D = 1) (input req_t a [3], input logic [1:0] k, output int w);
  assign #D w = $bits(a[k].strb);
endmodule
