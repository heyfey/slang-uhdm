module wrap (output logic [7:0] w);
  localparam int A = 5;
  wire [7:0] n = A[3:0] + 1;
  assign w = n;
endmodule
module dut (output logic [7:0] w);
  wrap u (.w(w));
endmodule
