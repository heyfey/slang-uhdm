class D #(type T);
  typedef enum {A, B} e_t;
  e_t e;
endclass
module top (output logic [7:0] y);
  assign y = 8'd1;
endmodule
