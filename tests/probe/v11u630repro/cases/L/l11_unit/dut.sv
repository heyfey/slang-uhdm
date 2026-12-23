localparam [3:0] A = 3;
module dut (output logic [127:0] w);
  assign w = {A, 1'b0};
endmodule
