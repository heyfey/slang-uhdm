module dut (output logic [3:0] o);
  localparam logic [1:0][7:0] P = 16'h1F2E;
  assign o = P[1];
endmodule
