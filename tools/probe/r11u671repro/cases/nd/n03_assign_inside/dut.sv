module dut #(parameter [2:0][7:0] P = 24'h010203) (input logic [7:0] a, output logic [2:0] m);
  for (genvar i = 0; i < 3; i++) begin : g
    wire w;
    assign w = a inside {P[i]};
    assign m[i] = w;
  end
endmodule
