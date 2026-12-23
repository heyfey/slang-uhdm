package pk;
  localparam real R = 2.0;
endpackage
module dut (output logic [31:0] o);
  import pk::*;
  assign o = R;
endmodule
