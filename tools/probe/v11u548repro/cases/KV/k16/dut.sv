package pk;
  localparam int W = $bits(logic [11:0]);
endpackage
module dut (output logic [pk::W-1:0] o);
  assign o = '1;
endmodule
