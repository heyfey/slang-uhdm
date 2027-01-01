module top #(parameter P = 1) (input logic a, output logic b);
  case (P)
    0: begin
      assign b = 1'b0;
    end
    default: begin
      assign b = a;
    end
  endcase
endmodule
