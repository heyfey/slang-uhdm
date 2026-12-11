module dut #(parameter [2:0][7:0] P = 24'h010203) (input logic [7:0] a, output logic [2:0] m);
  if (1) begin : g
    wire w = a inside {P[1]};
    assign m[1] = w;
  end
endmodule
