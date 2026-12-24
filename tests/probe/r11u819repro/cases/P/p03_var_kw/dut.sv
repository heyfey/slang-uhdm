module top #(parameter int N = 2) (output logic o);
  logic [N<<1:0] x;
  assign o = x[0];
endmodule
