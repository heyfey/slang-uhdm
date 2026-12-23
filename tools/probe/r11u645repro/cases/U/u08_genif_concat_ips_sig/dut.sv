parameter int unsigned ZB = 6;
parameter int unsigned RB = 22;
parameter bit [31:0] RV = 32'h01234567;
module dut (input logic [3:0] b, input logic [31:0] w, output logic [25:0] y);
  if (1) begin : g
    assign y = {b, w[ZB +: RB]};
  end
endmodule
