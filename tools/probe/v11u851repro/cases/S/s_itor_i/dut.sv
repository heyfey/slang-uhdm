module top(output logic [3:0] u);
  localparam int P = 5;
  assign u = $rtoi($itor(P));
endmodule
