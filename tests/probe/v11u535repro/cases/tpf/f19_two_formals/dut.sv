module sub #(parameter type T = logic [3:0]) (input logic [7:0] a, input logic [15:0] b, output logic [3:0] y);
  function automatic logic [3:0] f(T [1:0] x, T [3:0] z); return x[1] ^ z[3]; endfunction
  assign y = f(a, b);
endmodule
module dut(input logic [7:0] a, input logic [15:0] b, output logic [3:0] y0);
  sub u0(.a(a), .b(b), .y(y0));
endmodule
