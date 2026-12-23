package pk;
  typedef struct packed {
    logic [7:0] hi;
    logic [3:0] lo;
  } cfg_t;
  localparam cfg_t CFG = '{hi: 8'd9, lo: 4'h2};
endpackage
interface ifc import pk::*; #(parameter cfg_t C = CFG) ();
  logic [7:C.lo] d;
  logic [7:C.lo] e;
endinterface
module dut (output logic o);
  ifc u ();
  assign u.d = 0;
  assign u.e = 0;
  assign o = u.d[7] ^ u.e[7];
endmodule
