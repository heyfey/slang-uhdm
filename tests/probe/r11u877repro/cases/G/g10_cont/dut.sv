module top #(parameter P = 1) (input logic a, output logic b);
  logic c;
  assign c = (P == 1) ? a : 1'b0;
  if (P == 1) begin
    assign b = c;
  end
endmodule
