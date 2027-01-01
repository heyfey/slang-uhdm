interface ifc #(parameter P = 1) (input logic a);
  logic c, b;
  always @(a)
    if (a) begin
      c = 1;
    end
  if (P == 1) begin
    assign b = a;
  end
endinterface

module top(input logic a);
  ifc i(.a(a));
endmodule
