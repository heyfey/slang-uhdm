parameter bit [25:0] Q = 26'h5;
parameter bit [25:0] P = Q;
module dut(output logic [25:0] o);
  assign o = P;
endmodule
