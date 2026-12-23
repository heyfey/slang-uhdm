package wp;
  typedef logic [3:0] nib_t;
  typedef nib_t nal_t;
endpackage
module dut (input logic [3:0] d, output logic [3:0] q);
  wp::nal_t v;
  assign v = d;
  assign q = v;
endmodule
