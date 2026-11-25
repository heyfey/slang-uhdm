interface sel #(parameter type T = logic [5:0], parameter int N = 3);
  function automatic T pick(int i, T [N-1:0] d); return d[i]; endfunction
endinterface
module dut(input logic [17:0] d, output logic [5:0] y0, output logic [9:0] y1);
  sel u0();
  sel #(.T(logic [9:0]), .N(1)) u1();
  assign y0 = u0.pick(1, d);
  assign y1 = u1.pick(0, d[9:0]);
endmodule
