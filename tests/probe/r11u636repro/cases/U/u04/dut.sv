parameter bit [31:0] Q = 32'h1C0;
parameter bit [31:6] P = 26'(Q >> 6);
module dut(output logic [25:0] o);
  assign o = P;
endmodule
