module wrap (output logic [7:0] w);
  if (1) begin : g
    localparam int A = 5;
    assign w = A[3:0] + 1;
  end
endmodule
module dut (output logic [7:0] w);
  wrap u (.w(w));
endmodule
