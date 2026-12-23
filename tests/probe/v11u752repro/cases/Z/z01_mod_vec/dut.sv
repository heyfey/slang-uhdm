package pk;
  parameter logic [7:0] MASK = 8'hA5;
endpackage
module top(output logic [7:0] m);
  assign m = pk::MASK;
endmodule
