interface ifc;
  typedef enum logic [1:0] {I[3]} i_t;
  i_t v = I2;
endinterface
module top();
  ifc u();
endmodule
