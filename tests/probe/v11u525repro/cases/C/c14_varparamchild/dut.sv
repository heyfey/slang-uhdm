module child #(parameter int W = 4) (input logic [W-1:0] a, output logic [W-1:0] y);
  var logic [W-1:0] v;
  always_comb v = a;
  assign y = v;
endmodule
module dut(input logic [3:0] a, output logic [3:0] y, output logic [1:0] z);
  child #(4) c0(.a(a), .y(y));
  child #(2) c1(.a(a[1:0]), .y(z));
endmodule
