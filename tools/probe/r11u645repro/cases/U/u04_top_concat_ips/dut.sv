parameter int unsigned ZB = 6;
parameter int unsigned RB = 22;
parameter bit [31:0] RV = 32'h01234567;
module dut (input logic [3:0] b, output logic [25:0] y);
  assign y = {b, RV[ZB +: RB]};
endmodule
