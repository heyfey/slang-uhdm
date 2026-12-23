module a17_genvar_dep ();
  for (genvar i = 1; i < 4; i++) begin : g
    logic [3:0] a [i];
    logic [3:0] b [i*2];
    wire  [3:0] w [i+1];
  end
endmodule
