module dut(output logic [7:0] o);
  localparam integer T [3] = '{default: 32'd90};
  assign o = 8'h0;
endmodule
