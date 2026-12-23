interface sel #(parameter type T = logic [7:0], parameter int N = 2);
  function automatic T pick(logic [N-1:0] s, T [N-1:0] d);
    for (int i = 0; i < N; ++i) if (s[i]) return d[i];
    return '0;
  endfunction
endinterface
module dut(input logic [1:0] s, input logic [1:0][7:0] d, output logic [7:0] y);
  sel u();
  assign y = u.pick(s, d);
endmodule
