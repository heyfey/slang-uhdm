`define DL 3
module top(input a, output b);
  if (1) begin : g
    assign #`DL b = a;
  end
endmodule
