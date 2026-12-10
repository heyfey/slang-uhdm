interface ifc;
  typedef enum logic [1:0] { A, B } e_t;
  logic [3:0] w;
  assign w[1:0] = B;
endinterface
module top;
  ifc i();
endmodule
