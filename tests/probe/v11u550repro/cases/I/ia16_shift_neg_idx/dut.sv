// v11u550 I/ia16_shift_neg_idx
module dut(input logic [7:0] s, output logic [7:0] v);
  always_comb begin
    v = '0;
    v[(s[0 +: 3] << 1) >> 1] = 1'b1;
    v[~s[3 +: 3]] = 1'b1;
  end
endmodule
