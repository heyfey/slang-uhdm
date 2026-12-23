package pk;
  typedef logic [2:0] size_t;
endpackage
module dut (input logic [7:0] a, output logic [5:0] o);
  for (genvar k = 0; k < 2; k++) begin : g
    assign o[k*3 +: 3] = pk::size_t'(a >> k);
  end
endmodule
