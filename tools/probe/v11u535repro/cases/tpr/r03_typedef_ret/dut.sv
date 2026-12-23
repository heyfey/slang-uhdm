typedef logic [5:0] w6_t;
module sub #(parameter type T = w6_t) (input logic [31:0] a, output logic [5:0] y);
  function automatic T f(logic [31:0] v); return v[5:0]; endfunction
  assign y = f(a);
endmodule
module dut(input logic [31:0] a, output logic [5:0] y0);
  sub u0(.a(a), .y(y0));
endmodule
