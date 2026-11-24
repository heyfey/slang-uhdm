module sub(input logic [3:0] a, output logic [3:0] y);
  var logic [3:0] v;
  always_comb v = ~a;
  assign y = v;
endmodule
module dut(input logic [3:0] a, output logic [3:0] y);
  sub u(.a(a), .y(y));
endmodule
