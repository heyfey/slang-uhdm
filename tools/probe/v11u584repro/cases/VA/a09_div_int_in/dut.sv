module dut (output logic [31:0] o);
  localparam real Q = 3.0;
  localparam real R = (Q / 2) + 0.5;
  assign o = 0;
endmodule
