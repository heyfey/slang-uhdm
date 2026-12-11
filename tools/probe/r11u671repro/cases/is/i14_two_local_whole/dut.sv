module dut (output logic [15:0] o);
  localparam [1:0][7:0] P = 16'h1234;
  assign o = P;
endmodule
