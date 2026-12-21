package pk;
  parameter logic [1:0] SD = 2'd1;
  parameter logic [3:0] SO = 4'o11;
endpackage
module top(output logic [3:0] o);
  logic [3:0] v = pk::SD;
  logic [3:0] w = pk::SO;
  assign o = v + w;
endmodule
