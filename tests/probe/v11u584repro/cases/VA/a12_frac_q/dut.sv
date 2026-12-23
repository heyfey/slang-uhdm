module dut (output logic [31:0] o);
  localparam real Q = 1.5;
  localparam real R = Q * 2;
  assign o = 0;
endmodule
