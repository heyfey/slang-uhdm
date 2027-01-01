module t(input logic [4:0] v, output logic [4:0] o);
  typedef union packed { logic [4:0] a; logic [4:0] b; } x_t;
  wire x_t w;
  assign w = v;
  assign o = w;
endmodule
