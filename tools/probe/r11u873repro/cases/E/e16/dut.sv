interface i (input .p(w[3:0]));
wire [7:0] w;
endinterface
module top;
  logic [3:0] x;
  i u (.p(x));
endmodule
