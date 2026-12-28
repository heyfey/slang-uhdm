module top(output logic [3:0] u);
  localparam int P = 5;
  assign u = $onehot0(P);
endmodule
