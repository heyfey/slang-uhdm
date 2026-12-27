module top(output reg [3:0] o);
  initial begin
    o = 0;
    do o = o + 1; while (o < 4);
  end
endmodule
