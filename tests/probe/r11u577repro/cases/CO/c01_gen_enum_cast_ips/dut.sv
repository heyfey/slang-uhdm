// § genCaCastOrphanOperandNames577 (residue of pass 577: tools/probe/r11u577repro/README.md)
// A generate scope's continuous assignment: select target, the whole right
// side a cast whose operand is an indexed part select (uhdm2rtlil
// ff_whole_array_reset_varselect_elem_write, reduced).
package p;
  typedef enum logic [2:0] {A = 3'b101, B = 3'b010} e_t;
endpackage
module dut #(parameter int N = 2) (input logic [3*N-1:0] f, output p::e_t w [N]);
  for (genvar s = 0; s < N; s++) begin : g
    assign w[s] = p::e_t'(f[s*3 +: 3]);
  end
endmodule
