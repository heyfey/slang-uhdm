// § lvMidSelTrailSelDoubled577 (residue of pass v11u577: tools/probe/v11u577repro/README.md)
module dut #(parameter int P = 1) (input logic [7:0] a, output logic [31:0] q);
  typedef struct packed { logic [1:0][7:0] e; } o_t;
  typedef struct packed { o_t [1:0] ops; } l_t;
  if (1) begin : g
    l_t l;
    always_comb begin l = '0; l.ops[P].e[P-1] = a; end
    assign q = l;
  end
endmodule
