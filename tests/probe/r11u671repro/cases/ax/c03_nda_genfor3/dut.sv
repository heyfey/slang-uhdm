module dut (input logic [7:0] a, output logic [7:0] o [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    wire [7:0] w = a ^ 8'h1;
    assign o[i] = w;
  end
endmodule
