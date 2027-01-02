package pk;
  parameter time TP = 7;
  parameter int IP = 7;
  parameter logic [7:0] LP = 8'h5;
endpackage
module t;
  import pk::*;
  reg [63:0] x = TP;
endmodule
