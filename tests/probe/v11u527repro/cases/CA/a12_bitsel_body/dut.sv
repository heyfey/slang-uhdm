module m(input logic [7:0] a, b [3:0], output logic [7:0] y);
  assign y = {7'b0, b[0]};
endmodule
