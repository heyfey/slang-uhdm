module dut (output logic [31:0] o);
  localparam real Q = -2.0;
  localparam real R = -Q * 1.0;
  assign o = 0;
endmodule
