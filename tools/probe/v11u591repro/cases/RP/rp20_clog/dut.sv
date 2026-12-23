module dut(output logic [31:0] o);
  localparam real R = $clog2(1024) * 1.0e9;
  assign o = 0;
endmodule
