module dut #(parameter int W = 2) (output logic [7:0] o);
  localparam logic [3:0][7:0] R = 32'h01020304;
  assign o = R[W-1];
endmodule
