// v11u550 I/ia04_under_add
module dut(input logic [7:0] s, input logic d, output logic [7:0] v);
  always_comb begin
    v = '0;
    v[s[0 +: 2] + 3'd1] = d;
  end
endmodule
