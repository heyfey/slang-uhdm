module dut(output logic [7:0] o);
  for (genvar i = 0; i < 2; i++) begin : g
    localparam logic [7:0] T [3] = '{default: 8'h5A};
  end
  assign o = 8'h0;
endmodule
