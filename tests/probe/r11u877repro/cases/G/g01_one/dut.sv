module top #(parameter P = 1) (input logic a, output logic b);
  if (P == 1) begin
    assign b = a;
  end
endmodule
