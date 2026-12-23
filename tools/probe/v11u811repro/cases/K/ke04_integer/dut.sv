module dut(output logic [7:0] o);
  localparam integer X = 90;
  localparam integer T [3] = '{default: X};
  assign o = 8'h0;
endmodule
