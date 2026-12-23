module sub #(parameter type T = bit [1:0]) (input logic [7:0] d, output logic [1:0] y);
  function automatic logic [1:0] pick(input T [3:0] v); return v[3]; endfunction
  assign y = pick(d);
endmodule
module dut(input logic [7:0] d, output logic [1:0] y0);
  sub u0(.d(d), .y(y0));
endmodule
