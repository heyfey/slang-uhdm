package pk;
  typedef struct packed {
    logic [7:0] hi;
    logic [3:0] lo;
  } cfg_t;
  localparam cfg_t CFG = '{hi: 8'd9, lo: 4'd2};
endpackage
interface ifc import pk::*; #(parameter cfg_t C = CFG) ();
  logic [7:C.lo] d;
endinterface
module sub (ifc p, output logic o);
  logic [7:p.C.lo] q;
  assign q = p.d;
  assign o = q[7];
endmodule
module dut (output logic o);
  ifc u ();
  assign u.d = 0;
  sub s (.p(u), .o(o));
endmodule
