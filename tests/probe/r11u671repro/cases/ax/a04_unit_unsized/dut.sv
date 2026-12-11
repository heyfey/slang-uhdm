parameter ZB = 6;
parameter RB = 22;
module dut(input logic a, input logic [31:0] w, output logic [31:0] y);
  if (1) begin : g
    assign y = {a, w[ZB +: RB]};
  end
endmodule
