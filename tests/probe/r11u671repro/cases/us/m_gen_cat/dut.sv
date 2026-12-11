module dut(input logic a, output logic [22:0] y);
  parameter int unsigned ZB = 6;
  parameter int unsigned RB = 22;
  parameter bit [31:ZB] RV = 26'h0123456;
  if (1) begin : g
    assign y = {a, RV[ZB +: RB]};
  end
endmodule
