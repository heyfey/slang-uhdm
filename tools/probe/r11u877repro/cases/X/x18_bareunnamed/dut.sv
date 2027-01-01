module top (input logic a, output logic b);
  logic c;
  always @(a)
    if (a) begin
      c = 1;
    end
  generate
    begin
      assign b = a;
    end
  endgenerate
endmodule
