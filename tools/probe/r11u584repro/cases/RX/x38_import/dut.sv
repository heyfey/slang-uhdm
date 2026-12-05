package pk;
  localparam real R = -2.0;
endpackage
module dut import pk::*; (output logic [31:0] o);
  assign o = R;
endmodule
