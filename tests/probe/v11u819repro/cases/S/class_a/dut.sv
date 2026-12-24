package pk;
  localparam int PN = 2;
  class C;
    logic [(4'd1 << 3):0] d;
  endclass
endpackage
module dut (output logic o);
  import pk::*;
  C c;
  assign o = 1'b0;
endmodule
