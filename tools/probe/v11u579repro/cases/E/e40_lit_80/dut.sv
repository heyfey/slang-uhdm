module dut (output logic [15:0] o);
  localparam logic [4:0][15:0] P = 80'h1111_2222_3333_4444_5555;
  assign o = P[1];
endmodule
