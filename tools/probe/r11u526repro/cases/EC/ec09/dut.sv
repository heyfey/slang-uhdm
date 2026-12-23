// logic'(1'b1) and bit'(0) one-bit casts, base bit [0:0]
module top(output logic o);
  typedef enum bit { A = bit'(0), B = logic'(1'b1) } e_t;
  e_t e;
  assign e = B;
  assign o = e;
endmodule
