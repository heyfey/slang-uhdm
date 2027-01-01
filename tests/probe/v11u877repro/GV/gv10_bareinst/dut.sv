module sub;
  logic s;
endmodule
module top #(parameter P = 1) (input logic a, output logic b);
  logic c;
  always @(a) begin
    c = a;
  end
  generate
    begin
      sub u ();
    end
  endgenerate
  if (P == 1) begin
    assign b = a;
  end
endmodule
