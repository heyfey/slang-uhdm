module top #(parameter P = 1) (input logic a, output logic b);
  logic c;
  initial begin
    c = a;
  end
  if (P == 1) begin : genblk1
    assign b = a;
  end
endmodule
