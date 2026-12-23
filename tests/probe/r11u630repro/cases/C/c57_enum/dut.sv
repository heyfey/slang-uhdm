module dut (output [2:0] w);
  typedef enum logic [1:0] {X0, X1, X2} e_t;
  assign w = {X2, 1'b1};
endmodule
