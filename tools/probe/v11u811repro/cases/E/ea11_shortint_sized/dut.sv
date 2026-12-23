module dut(output logic [7:0] o);
  localparam shortint T [3] = '{default: 16'd90};
  assign o = 8'h0;
endmodule
