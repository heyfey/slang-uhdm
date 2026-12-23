localparam A = 16;
localparam [A:0] MAP = 5;
module m1();
  parameter D = MAP;
endmodule
module top();
  if (1) begin : g
    m1 a();
  end
endmodule
