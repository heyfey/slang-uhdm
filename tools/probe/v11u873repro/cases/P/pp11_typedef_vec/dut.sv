typedef logic [1:0][3:0] v_t;
module sub(a);
  input v_t a;
endmodule
module top;
  v_t a;
  sub u(.a(a));
endmodule
