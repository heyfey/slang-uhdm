module dut (output logic [7:0] o);
  localparam logic [1:0][1:0][7:0] P = 32'h11223344;
  assign o = P[1][0];
endmodule
