module dut(input logic a, input logic [31:0] w, output logic [31:0] y);
  parameter int unsigned ZB = 6;
  parameter int unsigned RB = 22;
  parameter bit [31:ZB] RV = 26'h0123456;
  for (genvar i = 0; i < 3; i++) begin : g
    assign y = {a, RV[ZB +: RB]};
  end
endmodule
