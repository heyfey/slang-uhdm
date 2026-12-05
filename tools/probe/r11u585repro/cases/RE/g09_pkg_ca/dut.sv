package pk;
  localparam real R = 1.25;
endpackage
module dut (output logic [7:0] o);
  assign o = pk::R;
endmodule
