parameter bit [31:6] Q = 26'h5;
parameter bit [31:6] P = Q;
module dut(output logic [25:0] o);
  assign o = P;
endmodule
