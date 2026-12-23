parameter int unsigned ZB = 6;
parameter int unsigned RB = 22;
parameter bit [31:ZB] RV = 26'h0123456;
module c3(input logic a, output logic [31:0] y);
  if (1) begin : g
    assign y = {a, RV[ZB +: RB]};
  end
endmodule
module c2(input logic a, output logic [31:0] y);
  c3 u (.a(a), .y(y));
endmodule
module c1(input logic a, output logic [31:0] y);
  c2 u (.a(a), .y(y));
endmodule
module dut(input logic a, output logic [31:0] y);
  c1 u (.a(a), .y(y));
endmodule
