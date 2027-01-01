module top #(parameter P = 1) (input logic a, output logic b);
  if (P == 1) begin : n
    logic c;
    initial begin
      c = 1'b0;
    end
    case (P)
      1: begin
        assign b = a;
      end
      default: begin
        assign b = 1'b0;
      end
    endcase
  end
endmodule
