`define D(W) arg_sink #(.P(W)) u_d (.po(po));
module top(output logic [31:0] po);
`D(5)
endmodule
module arg_sink #(parameter P = 1)(output logic [31:0] po);
  assign po = P;
endmodule
