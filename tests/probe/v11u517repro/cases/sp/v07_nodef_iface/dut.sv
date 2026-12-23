package cfg;
  typedef struct packed { int SIZE; int XLEN; } cfg_t;
endpackage
interface ifc import cfg::*; #(parameter cfg_t P);
  logic [P.XLEN-1:0] d;
endinterface
module dut import cfg::*; (output logic [63:0] q);
  localparam cfg_t P = '{SIZE: 8, XLEN: 64};
  ifc #(P) i();
  assign i.d = '1;
  assign q = i.d;
endmodule
