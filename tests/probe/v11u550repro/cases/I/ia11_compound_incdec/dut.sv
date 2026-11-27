// v11u550 I/ia11_compound_incdec
module dut(input logic [7:0] s, output logic [3:0] v, output logic [7:0] m [4]);
  always_comb begin
    v = '0;
    for (int k = 0; k < 4; k++) m[k] = '0;
    v[s[0 +: 2]] |= 1'b1;
    m[s[2 +: 2]]++;
  end
endmodule
