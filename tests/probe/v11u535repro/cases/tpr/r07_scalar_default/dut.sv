module sub #(parameter type T = logic) (input logic [31:0] a, output T y);
  function automatic T f(logic [31:0] v); return v[0]; endfunction
  assign y = f(a);
endmodule
module dut(input logic [31:0] a, output logic y0, output logic [3:0] y1);
  sub u0(.a(a), .y(y0));
  sub #(.T(logic [3:0])) u1(.a(a), .y(y1));
endmodule
