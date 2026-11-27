// v11u550 I/ia08_target_ips_base
module dut(input logic [7:0] s, input logic [3:0] d, output logic [15:0] v);
  always_comb begin
    v = '0;
    v[s[0 +: 2]*4 +: 4] = d;
    v[s[2 +: 3] -: 2] = d[1:0];
  end
endmodule
