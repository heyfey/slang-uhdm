module top(output reg z);
  always @* begin
    var reg rx;
    rx = 1'b1;
    z = rx;
  end
endmodule
