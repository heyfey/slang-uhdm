package pk;
  typedef struct packed {
    logic [7:0] hi;
    logic [3:0] lo;
  } cfg_t;
  localparam cfg_t CFG = '{hi: 8'd9, lo: 4'h2};
endpackage
interface ifc import pk::*; ();
  localparam cfg_t L = '{hi: 8'd9, lo: 4'h2};
  logic [7:L.lo] d;
endinterface
module dut (output logic o);
  ifc u ();
  assign u.d = 0;
  assign o = u.d[7];
endmodule
