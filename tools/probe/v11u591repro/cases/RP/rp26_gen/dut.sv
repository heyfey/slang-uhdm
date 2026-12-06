module dut(output logic [31:0] o);
  if (1) begin : g
    localparam real R = 1.0e10;
  end
  assign o = 0;
endmodule
