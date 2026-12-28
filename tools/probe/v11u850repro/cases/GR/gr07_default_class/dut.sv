class E; endclass
class D #(type T = E, type U);
  int k;
endclass
module top (output logic [7:0] y);
  assign y = 8'd1;
endmodule
