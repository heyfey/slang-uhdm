package pk;
  typedef logic [2:0] size_t;
endpackage
localparam int UX = pk::size_t'(11);
module dut (output logic [3:0] o);
  assign o = UX;
endmodule
