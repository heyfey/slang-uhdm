module sub #(parameter type T = logic [7:0]) (input logic [31:0] a, output logic [7:0] y);
  if (1) begin : g
    assign y = T'(a);
  end
endmodule
module dut(input logic [31:0] a, output logic [7:0] y0);
  sub u0(.a(a), .y(y0));
endmodule
