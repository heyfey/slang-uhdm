module sub #(parameter real G = 1.0, parameter bit B = 1) (input logic [7:0] a, output logic [11:0] y);
  localparam int K = int'(B ? G : 1.0);
  assign y = a * 4'(K);
endmodule
module dut(input logic [7:0] a, output logic [11:0] y);
  sub #(.G(3.25)) u(.a(a), .y(y));
endmodule
