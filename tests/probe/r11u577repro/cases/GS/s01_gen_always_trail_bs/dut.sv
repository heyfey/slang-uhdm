// A member path ending in a bit select written in an always block of a
// generate scope (uhdm2rtlil genscope_struct_array_elem_member_write, reduced).
module dut(input logic [7:0] a, output logic [15:0] q);
  typedef struct packed { logic [1:0][7:0] e; } o_t;
  typedef struct packed { o_t [1:0] ops; } l_t;
  if (1) begin : g1
    l_t l;
    always_comb begin l = '0; l.ops[1].e[1] = a; end
    assign q = l.ops[1];
  end
endmodule
