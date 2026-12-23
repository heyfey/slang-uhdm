module dut (output logic [7:0] o);
  localparam int unsigned W = 8;
  if (1) begin : g
    assign o = -W'(5);
  end
endmodule
