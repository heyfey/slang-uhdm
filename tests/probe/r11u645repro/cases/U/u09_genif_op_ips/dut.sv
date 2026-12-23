parameter int unsigned ZB = 6;
parameter int unsigned RB = 22;
parameter bit [31:0] RV = 32'h01234567;
module dut (input logic [21:0] b, output logic [21:0] y);
  if (1) begin : g
    assign y = b & RV[ZB +: RB];
  end
endmodule
