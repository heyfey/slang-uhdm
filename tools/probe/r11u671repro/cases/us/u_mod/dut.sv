parameter int unsigned ZB = 6;
parameter int unsigned RB = 22;
parameter bit [31:ZB] RV = 26'h0123456;
module dut(output logic [21:0] y);
  assign y = RV[ZB +: RB];
endmodule
