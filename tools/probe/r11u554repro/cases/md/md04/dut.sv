// a multidimensional packed localparam with a concatenation initializer, selected for a child override in a generate-for block
module leaf #(parameter bit [1:0] V = '0) (output logic [1:0] o);
  assign o = V;
endmodule
module dut (output logic [1:0][1:0] o);
  for (genvar i = 0; i < 2; i++) begin : g
    localparam bit [1:0][1:0] T = {2'h2, 2'h1};
    leaf #(.V(T[i])) u (.o(o[i]));
  end
endmodule
