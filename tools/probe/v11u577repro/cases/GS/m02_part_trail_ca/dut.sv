// § lvMidSelTrailSelDoubled577 (residue of pass v11u577: tools/probe/v11u577repro/README.md)
module dut(input logic [7:0] a, output logic [31:0] q);
  typedef struct packed { logic [1:0][7:0] e; } o_t;
  typedef struct packed { o_t [1:0] ops; } l_t;
  l_t l;
  assign l.ops[1].e[1][3:0] = a[3:0];
  assign q = l;
endmodule
