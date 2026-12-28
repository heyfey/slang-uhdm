module top(output logic [3:0] u);
  localparam int P = 5;
  assign u = $countbits(P, 1'b1);
endmodule
