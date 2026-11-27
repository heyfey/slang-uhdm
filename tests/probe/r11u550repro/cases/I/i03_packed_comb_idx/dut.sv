// r11u550 I/i03: packed 2-D LHS `v[i][sel[i*2 +: 2]] = 1` in always_comb (packed_dim_index_is_part_select).
module dut(input logic [7:0] sel, input logic [1:0] en, output logic [1:0][3:0] v);
  always_comb begin
    for (int i = 0; i < 2; i++) begin
      v[i] = '0;
      if (en[i]) v[i][sel[i*2 +: 2]] = 1'b1;
    end
  end
endmodule
