module sub(input logic a);
endmodule
module top;
  localparam K = 1;
  logic [2:0] w;
  sub u(.a(w[K]));
endmodule
