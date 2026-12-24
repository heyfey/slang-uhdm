class B;
  localparam P = $bits(logic [5:0]);
endclass
class D extends B;
  localparam Q = P + 1;
endclass
module test;
endmodule
