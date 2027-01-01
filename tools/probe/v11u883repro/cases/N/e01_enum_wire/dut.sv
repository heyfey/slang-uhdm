module t(input logic [4:0] v, output logic [4:0] o);
  typedef enum logic [4:0] {A, B} e_t;
  wire e_t w;
  assign w = e_t'(v);
  assign o = w;
endmodule
