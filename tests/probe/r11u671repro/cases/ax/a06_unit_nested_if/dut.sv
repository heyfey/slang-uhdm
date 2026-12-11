parameter int unsigned ZB = 6;
parameter int unsigned RB = 22;
module dut(input logic a, input logic [31:0] w, output logic [31:0] y);
  if (1) begin : g
    if (1) begin : h
      assign y = {a, w[ZB +: RB]};
    end
  end
endmodule
