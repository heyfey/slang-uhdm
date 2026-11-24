parameter int Z = 1;
module c;
  for (genvar Z = 0; Z < 1; Z++) begin : g
    logic [7:Z] v;
  end
endmodule
module top; c u(); endmodule
