parameter int unsigned Z = 6;
parameter bit [31:Z] P = 26'h7;
module dut(output logic [25:0] o);
  assign o = P;
endmodule
