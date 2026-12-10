module wrap (output logic [7:0] w);
  localparam logic [15:0] A = 16'h1234;
  assign w = A[11:4] ^ 8'hff;
endmodule
module dut (output logic [7:0] w);
  wrap u (.w(w));
endmodule
