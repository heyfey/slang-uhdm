// v11u550 I/ia12_call_in_idx
module dut(input logic [7:0] s, output logic [3:0] v);
  function automatic logic [1:0] g(input logic [1:0] x); return x ^ 2'b01; endfunction
  always_comb begin
    v = '0;
    v[g(s[0 +: 2])] = 1'b1;
  end
endmodule
