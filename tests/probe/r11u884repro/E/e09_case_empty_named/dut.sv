module top #(parameter P = 0) (input logic a, output logic b);
  assign b = a;
  case (P)
    0 : begin : n end
    1 : begin assign b = a; end
  endcase
endmodule
