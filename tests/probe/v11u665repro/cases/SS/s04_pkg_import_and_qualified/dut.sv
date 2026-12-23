package pk;
  localparam PW = 8;
endpackage
module dut (input logic [31:0] a, output logic [31:0] o, p);
  import pk::*;
  assign o = {<<PW{a}};
  assign p = {<<pk::PW{a}};
endmodule
