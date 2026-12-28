module top(output logic [3:0] u);
  localparam int P = 5;
  assign u = $size(P);
endmodule
