// v11u550 I/ia07_concat_elem
module dut(input logic [7:0] s, input logic [1:0] d, output logic [3:0] v, output logic b);
  always_comb begin
    v = '0;
    {v[s[0 +: 2]], b} = d;
  end
endmodule
