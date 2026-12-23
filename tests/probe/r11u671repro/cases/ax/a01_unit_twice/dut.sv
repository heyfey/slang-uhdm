parameter int unsigned ZB = 6;
parameter int unsigned RB = 22;
parameter bit [31:ZB] RV = 26'h0123456;
module sub(input logic a, output logic [31:0] y);
  if (1) begin : g
    assign y = {a, RV[ZB +: RB]};
  end
endmodule
module dut(input logic a, output logic [31:0] y0, y1);
  sub u0 (.a(a), .y(y0));
  sub u1 (.a(a), .y(y1));
endmodule
