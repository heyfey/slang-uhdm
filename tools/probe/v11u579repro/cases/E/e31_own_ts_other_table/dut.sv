module dut (output logic [7:0] o);
  localparam logic [1:0][15:0] Q = 32'h12345678;
  localparam logic [3:0][7:0] P = Q;
  assign o = P[1];
endmodule
