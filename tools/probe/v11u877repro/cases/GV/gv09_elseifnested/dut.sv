module top #(parameter P = 2) (input logic a, output logic b);
  logic c;
  if (1) begin : outer
    always @(a)
      if (a) begin
        c = 1;
      end
    if (P == 1) begin
      assign b = a;
    end
    else if (P == 2) begin
      assign b = ~a;
    end
  end
endmodule
