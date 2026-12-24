module test #(parameter int W = 4);
  class C;
    localparam A = $bits(logic [W-1:0]);
  endclass
endmodule
