module sub #(parameter type T = logic signed [7:0]) (input logic [31:0] a, output logic signed [15:0] y);
  assign y = T'(a);
endmodule
module dut(input logic [31:0] a, output logic signed [15:0] y0);
  sub u0(.a(a), .y(y0));
endmodule
