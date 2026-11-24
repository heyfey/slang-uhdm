class C #(type T = logic);
  T v;
endclass
module dut(input logic [7:0] d, output logic [7:0] q);
  C #(logic [7:0]) c;
  assign q = d;
endmodule
