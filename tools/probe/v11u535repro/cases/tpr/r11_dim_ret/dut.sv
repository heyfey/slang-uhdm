module sub #(parameter type T = logic [3:0]) (input logic [31:0] a, output logic [7:0] y);
  typedef T [1:0] pair_t;
  function automatic pair_t f(logic [31:0] v); return v[7:0]; endfunction
  assign y = f(a);
endmodule
module dut(input logic [31:0] a, output logic [7:0] y0);
  sub u0(.a(a), .y(y0));
endmodule
