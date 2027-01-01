module top #(parameter P = 1) (input logic a, output logic b);
  if (P == 1) begin : n
    if (P > 0) begin
      if (P > 0) begin
        assign b = a;
      end
    end
  end
endmodule
