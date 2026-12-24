class B #(parameter int P = $bits(logic [5:0]));
endclass
class D extends B #(4);
  localparam Q = $bits(bit [2:0]);
endclass
module test;
endmodule
