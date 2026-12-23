module sub #(parameter type T = bit [3:0]) (input logic [31:0] a, output logic [3:0] y);
  function automatic T f(logic [31:0] v); return v[3:0]; endfunction
  assign y = f(a);
endmodule
module dut(input logic [31:0] a, output logic [3:0] y0);
  sub u0(.a(a), .y(y0));
endmodule
