`define DL 3
module top(input a, output b);
  if (1) begin : g
    not #`DL n (b, a);
  end
endmodule
