package p;
  typedef struct packed { logic a; logic [2:0] off; } info_t;
  typedef union packed { logic [3:0] w; logic [1:0][1:0] h; } un_t;
endpackage
interface ifc import p::*; #(parameter info_t [1:0] P = '{'{a: 1'b1, off: 3'd3}, '{a: 1'b0, off: 3'd2}});
  logic [3:0] v;
  assign v = P[0];
endinterface
module dut (output logic [3:0] o);
  ifc i0 ();
  assign o = i0.v;
endmodule
