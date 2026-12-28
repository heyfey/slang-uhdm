class D #(type T, int N = 1);
  typedef enum {A, B} e_t;
endclass
module top (output logic [7:0] y);
  assign y = 8'd1;
endmodule
