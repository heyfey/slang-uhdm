module wrap (output logic [7:0] w [2]);
  localparam int A = 5;
  for (genvar i = 0; i < 2; i++) begin : g
    assign w[i] = A[3:0] + i;
  end
endmodule
module dut (output logic [7:0] w [2]);
  wrap u (.w(w));
endmodule
