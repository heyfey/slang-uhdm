module dut (output logic [31:0] o);
  localparam real A = -2.5;
  localparam real R = A + 0.5;
  assign o = R;
endmodule
