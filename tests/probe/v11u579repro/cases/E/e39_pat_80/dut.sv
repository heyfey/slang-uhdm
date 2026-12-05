module dut (output logic [15:0] o);
  localparam logic [4:0][15:0] P = '{16'h1111, 16'h2222, 16'h3333, 16'h4444, 16'h5555};
  assign o = P[1];
endmodule
