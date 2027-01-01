module top #(parameter P = 1) (input logic a, output logic b);
  logic c;
  initial begin
    case (P)
      1: begin c = 1; end
      default: begin c = 0; end
    endcase
  end
  if (P == 1) begin
    assign b = a;
  end
endmodule
