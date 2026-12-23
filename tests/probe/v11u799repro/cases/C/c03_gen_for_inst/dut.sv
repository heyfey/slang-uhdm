localparam A = 16;
localparam [A:0] MAP = 5;
module m1();
  parameter D = MAP;
endmodule
module top();
  for (genvar i = 0; i < 3; i++) begin : g
    m1 a();
  end
endmodule
