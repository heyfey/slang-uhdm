module dut (output logic [7:0] o);
  localparam int unsigned W = 8;
  if (1) begin : g
    assign o = 8'(3) - 8'(5);
  end
endmodule
