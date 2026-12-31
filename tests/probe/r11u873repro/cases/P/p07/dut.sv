typedef enum logic [1:0] { A, B } e_t;
module sub(a);
  output e_t a;
  assign a = B;
endmodule
module top;
  e_t a;
  sub u(.a(a));
endmodule
