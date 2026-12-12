interface bif #(parameter int W = 8);
  typedef logic [W-1:0] a_t;
  a_t a;
endinterface
module dut (input logic [7:0] d, output logic [7:0] q);
  for (genvar g = 0; g < 3; g++) begin : gb
    bif i();
    assign i.a = d;
  end
  assign q = gb[0].i.a;
endmodule
