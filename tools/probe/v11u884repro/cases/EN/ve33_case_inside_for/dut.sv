module top #(parameter P = 1) (input logic a, output logic b);
  assign b = a;
  for (genvar i = 0; i < 2; i++) begin : L
    case (i) 0 : begin end default : begin logic q; end endcase
  end
endmodule
