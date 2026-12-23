module dut (output logic [127:0] w);
  localparam [7:0] A = {4'h1, 4'h2};
  assign w = {A, 1'b0};
endmodule
