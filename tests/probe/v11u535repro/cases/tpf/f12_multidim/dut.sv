module sub #(parameter type T = logic [1:0], parameter int N = 2) (input logic [11:0] d, output logic [1:0] y);
  function automatic T pick(T [N:0][1:0] v); return v[2][1]; endfunction
  assign y = pick(d);
endmodule
module dut(input logic [11:0] d, output logic [1:0] y0);
  sub u0(.d(d), .y(y0));
endmodule
