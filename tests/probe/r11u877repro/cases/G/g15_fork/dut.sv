module top #(parameter P = 1) (input logic a, output logic b);
  logic c;
  initial fork
    c = 1'b0;
  join
  if (P == 1) begin
    assign b = a;
  end
endmodule
