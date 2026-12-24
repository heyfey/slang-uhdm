module top #(parameter int N = 2) (input logic [(N<<1)+1:0] x, output logic o);
  assign o = x[0];
endmodule
