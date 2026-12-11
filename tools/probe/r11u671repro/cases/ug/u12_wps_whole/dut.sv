parameter int unsigned ZB = 6;
module dut(input logic a, input logic [31:0] w, output logic [31:0] y);
  if (1) begin : g
    assign y = w[ZB-1:0];
  end
endmodule
