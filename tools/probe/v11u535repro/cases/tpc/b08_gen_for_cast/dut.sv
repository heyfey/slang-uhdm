module sub #(parameter type T = logic [3:0]) (input logic [31:0] a, output logic [7:0] y);
  for (genvar i = 0; i < 2; i++) begin : g
    assign y[i*4 +: 4] = T'(a >> (4*i));
  end
endmodule
module dut(input logic [31:0] a, output logic [7:0] y0);
  sub u0(.a(a), .y(y0));
endmodule
