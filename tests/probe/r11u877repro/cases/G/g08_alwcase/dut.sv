module top #(parameter P = 1) (input logic a, output logic b);
  logic c;
  always @(a)
    if (a) begin
      c = 1;
    end
    else begin
      c = 0;
    end
  if (P == 1) begin
    assign b = a;
  end
endmodule
