module top #(parameter P = 1) (input logic a, output logic b);
  logic c;
  always @(a)
    case (a)
      1'b1: begin c = 1; end
      default: begin c = 0; end
    endcase
  if (P == 1) begin
    assign b = a;
  end
endmodule
