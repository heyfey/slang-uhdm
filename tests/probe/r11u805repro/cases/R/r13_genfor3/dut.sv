module sub #(parameter real G = 1.0) (input logic [7:0] a, output logic [11:0] y);
  localparam int K = int'(G * 4.0);
  assign y = a * 4'(K);
endmodule
module dut(input logic [7:0] a, output logic [35:0] y);
  for (genvar i = 0; i < 3; i++) begin : g
    sub #(.G(3.25)) u(.a(a), .y(y[i*12 +: 12]));
  end
endmodule
