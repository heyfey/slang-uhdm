typedef logic [3:0] n_t;
class D #(type T = n_t, type U);
  int k;
endclass
module top (output logic [7:0] y);
  assign y = 8'd1;
endmodule
