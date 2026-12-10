interface ifc;
  typedef enum logic [1:0] {IA, IB} ie_t;
  logic [3:0] sig;
  assign sig[1:0] = IB;
endinterface
module top;
  ifc u();
endmodule
