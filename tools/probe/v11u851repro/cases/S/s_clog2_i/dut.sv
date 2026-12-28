module top(output logic [3:0] u);
  localparam int P = 5;
  assign u = $clog2(P);
endmodule
