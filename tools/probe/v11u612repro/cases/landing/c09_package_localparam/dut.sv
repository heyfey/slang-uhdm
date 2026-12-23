package cfg_pkg;
  localparam int A = 3;
  localparam int B = 0;
  localparam bit OK = A -> B;
endpackage
module dut (output logic o);
  assign o = cfg_pkg::OK;
endmodule
