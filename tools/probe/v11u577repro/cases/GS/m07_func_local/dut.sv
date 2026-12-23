// § lvMidSelTrailSelDoubled577 (residue of pass v11u577: tools/probe/v11u577repro/README.md)
module dut(input logic [7:0] a, output logic [31:0] q);
  typedef struct packed { logic [1:0][7:0] e; } o_t;
  typedef struct packed { o_t [1:0] ops; } l_t;
  function automatic l_t f(logic [7:0] x);
    l_t l;
    l = '0;
    l.ops[1].e[1] = x;
    return l;
  endfunction
  assign q = f(a);
endmodule
