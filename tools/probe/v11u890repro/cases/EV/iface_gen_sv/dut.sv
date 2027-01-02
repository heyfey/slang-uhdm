interface I();
  logic x;
endinterface
module top();
  for (genvar k = 0; k < 2; k++) begin : g
    I i();
  end
endmodule
