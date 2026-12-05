module dut (output logic [7:0] o);
  if (1) begin : g
    wire [7:0] w = 1.25;
    assign o = w;
  end
endmodule
