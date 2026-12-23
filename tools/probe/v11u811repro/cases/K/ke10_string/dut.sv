module dut(output logic [7:0] o);
  localparam string X = "ab";
  localparam string T [3] = '{default: X};
  assign o = 8'h0;
endmodule
