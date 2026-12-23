module dut(output logic [7:0] o);
  localparam int unsigned X = 90;
  localparam int unsigned T [3] = '{default: X};
  assign o = 8'h0;
endmodule
