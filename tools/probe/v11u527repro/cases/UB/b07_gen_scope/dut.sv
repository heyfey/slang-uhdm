parameter int Z = 2;
module c;
  for (genvar i = 0; i < 2; i++) begin : g
    logic [7:Z] v;
  end
  if (1) begin : h
    localparam int Z = 3;
    logic [7:Z] w;
  end
endmodule
module top; c u(); endmodule
