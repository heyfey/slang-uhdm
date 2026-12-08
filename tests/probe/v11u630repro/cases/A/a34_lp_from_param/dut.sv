module dut #(parameter int B = 3) (output logic [127:0] w);
  localparam [7:0] A = B * 2;
  assign w = {A, 1'b0};
endmodule
