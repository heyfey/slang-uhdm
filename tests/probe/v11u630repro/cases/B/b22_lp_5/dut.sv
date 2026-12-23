module dut (output logic [127:0] w);
  localparam A = 5;
  assign w = {A, 1'b0};
endmodule
