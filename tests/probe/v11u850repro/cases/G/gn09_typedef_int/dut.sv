class D #(type T);
  typedef int i_t;
  i_t k;
endclass
module top (output logic [7:0] y);
  assign y = 8'd1;
endmodule
