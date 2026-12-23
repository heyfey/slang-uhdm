module dut (output logic [31:0] o);
  localparam real Q = 2.0;
  localparam R = Q * Q;
  assign o = 0;
endmodule
