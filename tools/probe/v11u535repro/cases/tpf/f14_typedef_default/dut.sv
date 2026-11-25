typedef logic [2:0] w3_t;
module sub #(parameter type T = w3_t) (input logic [5:0] d, output logic [2:0] y);
  function automatic logic [2:0] pick(T [1:0] v); return v[0]; endfunction
  assign y = pick(d);
endmodule
module dut(input logic [5:0] d, output logic [2:0] y0);
  sub u0(.d(d), .y(y0));
endmodule
