module dut (output logic [31:0] n);
  localparam int P = $bits(bit [3:0]);
  assign n = P;
endmodule
