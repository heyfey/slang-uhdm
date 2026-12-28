class D #(type T);
  int k;
endclass
module top (output logic [7:0] y);
  D #(int) h;
  assign y = 8'd1;
endmodule
