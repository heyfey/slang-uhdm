// § elabCaSysCallRhsKeepsDef577 (residue of pass v11u577: tools/probe/v11u577repro/README.md)
typedef struct packed { logic v; logic [7:0] strb; } req_t;
module dut(input req_t a [3], input logic [1:0] k, output int w [2]);
  for (genvar g = 0; g < 2; g++) begin : gg
    assign w[g] = $countones(a[k].strb);
  end
endmodule
