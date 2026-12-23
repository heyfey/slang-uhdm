module sub #(parameter type T = logic [7:0]) (input logic [31:0] a, output logic [7:0] y);
  for (genvar i = 0; i < 1; i++) begin : g
    assign y = T'(a);
  end
endmodule
module dut(input logic [31:0] a, output logic [7:0] y0);
  sub #(.T(logic [15:0])) u0(.a(a), .y(y0));
endmodule
