// a multidimensional packed localparam with a concatenation initializer, module scope
module dut (output logic [1:0][1:0][1:0] o);
  localparam bit [1:0][1:0][1:0] T = {2'h2, 2'h1, 2'h0, 2'h3, 2'h1, 2'h0, 2'h3, 2'h2};
  assign o = T;
endmodule
