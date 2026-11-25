module sub #(parameter type T = logic) (input logic [3:0] d, output logic y);
  function automatic logic pick(T [3:0] v); return v[2]; endfunction
  assign y = pick(d);
endmodule
module dut(input logic [3:0] d, output logic y0);
  sub u0(.d(d), .y(y0));
endmodule
