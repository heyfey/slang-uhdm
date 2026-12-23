module sub #(parameter type T = logic [3:0]) (input logic [31:0] a, output T y);
  function automatic T f(logic [31:0] v); return v; endfunction
  function automatic T g(logic [31:0] v); return ~v; endfunction
  assign y = f(a) ^ g(a);
endmodule
module dut(input logic [31:0] a, output logic [3:0] y0, output int y1, output logic [12:0] y2);
  sub u0(.a(a), .y(y0));
  sub #(.T(int)) u1(.a(a), .y(y1));
  sub #(.T(logic [12:0])) u2(.a(a), .y(y2));
endmodule
