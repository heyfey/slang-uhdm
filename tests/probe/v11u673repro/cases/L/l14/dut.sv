module top;
  int r;
  initial begin
    r = 0;
    if (type(4'd3) == type(4'sd3)) r = 1;
  end
endmodule
