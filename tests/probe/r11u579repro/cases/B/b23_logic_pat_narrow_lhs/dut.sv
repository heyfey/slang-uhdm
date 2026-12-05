module dut (output logic [3:0] o);
  localparam logic [1:0][7:0] P = '{8'h1F, 8'h2E};
  assign o = P[1];
endmodule
