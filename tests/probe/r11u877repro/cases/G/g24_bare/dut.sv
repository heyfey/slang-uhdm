module top #(parameter P = 1) (input logic a, output logic b, output logic c);
  generate
    begin : nb
      assign c = a;
    end
  endgenerate
  if (P == 1) begin
    assign b = a;
  end
endmodule
