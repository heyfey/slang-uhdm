module wrap (output logic [7:0] w);
  localparam int A = 5;
  assign w = (A[3:0] == 5) ? 8'd1 : 8'd2;
endmodule
module dut (output logic [7:0] w);
  wrap u (.w(w));
endmodule
