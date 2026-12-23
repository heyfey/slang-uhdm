package pk;
  localparam real Q = 2.0;
endpackage
module dut (output logic [31:0] o);
  import pk::*;
  localparam real R = pk::Q * 2;
  assign o = 0;
endmodule
