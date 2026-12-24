class C;
  localparam A = $bits(logic [5:0]);
endclass
module test;
  C c;
  initial c = new;
endmodule
