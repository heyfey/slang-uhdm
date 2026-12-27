module top(input a, output [1:0] o);
  genvar this;
  for (this = 0; this < 2; this = this + 1) begin : g
    assign o[this] = a;
  end
endmodule
