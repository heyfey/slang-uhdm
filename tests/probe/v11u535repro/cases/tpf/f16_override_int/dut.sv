module sub #(parameter type T = logic [3:0]) (input logic [63:0] d, output logic [31:0] y);
  function automatic logic [31:0] pick(T [1:0] v); return v[1]; endfunction
  assign y = pick(d);
endmodule
module dut(input logic [63:0] d, output logic [31:0] y0, y1);
  sub u0(.d(d), .y(y0));
  sub #(.T(int)) u1(.d(d), .y(y1));
endmodule
