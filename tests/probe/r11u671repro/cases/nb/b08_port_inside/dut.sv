module dut (input logic [7:0] a, output logic o);
  if (1) begin : g
    wire w = a inside {8'h1};
    assign o = w;
  end
endmodule
