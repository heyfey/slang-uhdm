module top(output logic [3:0] u);
  parameter P = 4'b0101;
  assign u = $clog2(P);
endmodule
