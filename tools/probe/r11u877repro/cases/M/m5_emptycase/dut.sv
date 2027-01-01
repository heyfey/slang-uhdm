module top #(parameter u = 0) (input logic a, output logic b);
  assign b = a;
  case (u)
    0 : begin end
    1 : begin end
  endcase
endmodule
