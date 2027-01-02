package pk;
  parameter time TP = 7;
endpackage
module t;
  reg [63:0] x = pk::TP;
endmodule
