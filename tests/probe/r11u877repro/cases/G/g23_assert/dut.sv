module top #(parameter P = 1) (input logic clk, input logic a, output logic b);
  logic c;
  assert property (@(posedge clk) a) else begin
    c = 1;
  end
  if (P == 1) begin
    assign b = a;
  end
endmodule
