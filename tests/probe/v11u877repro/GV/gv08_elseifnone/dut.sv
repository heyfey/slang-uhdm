module top #(parameter P = 2) (input logic a, output logic b);
  logic c;
  always @(a)
    if (a)
      c = 1;
  if (P == 1) begin
    assign b = a;
  end
  else if (P == 2) begin
    assign b = ~a;
  end
  else begin
    assign b = 1'b0;
  end
endmodule
