// a multidimensional packed localparam with a concatenation initializer, in a generate-for block
module dut (output logic [1:0][1:0][1:0] o);
  for (genvar i = 0; i < 2; i++) begin : g
    localparam bit [1:0][1:0][1:0] T = {2'h2, 2'h1, 2'h0, 2'h3, 2'h1, 2'h0, 2'h3, 2'h2};
    assign o[i] = T[i];
  end
endmodule
