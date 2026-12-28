class D #(type T);
  localparam type L = T;
  int k;
endclass
module top (output logic [7:0] y);
  assign y = 8'd1;
endmodule
