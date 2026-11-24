module top #(parameter int M = 1) (input logic [3:0] d, output logic [7:0] q);
  case (M)
    1: begin : c
      reg [3:0] r = 4'hA;
      int k = 3;
      assign q = {r, d} + k;
    end
    default: begin : x assign q = '0; end
  endcase
endmodule
