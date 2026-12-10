module top;
  typedef enum logic [1:0] {A0, A1, A2} k_t;
  logic [3:0] v[2] = '{{A1, A2}, 4'd1};
endmodule
