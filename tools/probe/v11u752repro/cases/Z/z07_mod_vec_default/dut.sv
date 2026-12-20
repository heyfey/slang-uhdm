package pk;
  parameter logic [3:0] V = 4'h5;
endpackage
module top(output logic [3:0] m [2]);
  assign m = '{default: pk::V};
endmodule
