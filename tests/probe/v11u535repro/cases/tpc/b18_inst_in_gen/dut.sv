module sub #(parameter type T = logic [3:0]) (input logic [31:0] a, output T y);
  assign y = T'(a);
endmodule
module dut(input logic [31:0] a, output logic [3:0] y0, output logic [7:0] y1);
  if (1) begin : g
    sub u0(.a(a), .y(y0));
    sub #(.T(logic [7:0])) u1(.a(a), .y(y1));
  end
endmodule
