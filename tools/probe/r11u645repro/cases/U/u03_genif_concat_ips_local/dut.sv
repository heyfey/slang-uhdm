module dut (input logic [3:0] b, output logic [25:0] y);
  localparam int unsigned ZB = 6;
  localparam int unsigned RB = 22;
  localparam bit [31:0] RV = 32'h01234567;
  if (1) begin : g
    assign y = {b, RV[ZB +: RB]};
  end
endmodule
