package pk;
  localparam real A = 1.5;
endpackage
module dut (output logic [31:0] o);
  localparam real R = pk::A * 2.0;
  assign o = 0;
endmodule
