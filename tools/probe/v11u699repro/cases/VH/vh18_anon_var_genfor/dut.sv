module top (input logic [3:0] d, output logic [3:0] q);
  for (genvar g = 0; g < 3; g++) begin : gb
    struct { struct { logic [3:0] a; logic c; } slot[2]; logic v; } pk;
    assign pk.slot[1].a = d + 4'(g);
  end
  assign q = gb[2].pk.slot[1].a;
endmodule
