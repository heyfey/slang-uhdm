// v11u550 I/ia01_comb_bitsel
module dut(input logic [7:0] s, input logic d, output logic [3:0] v);
  always_comb begin
    v = '0;
    v[s[2 +: 2]] = d;
  end
endmodule
