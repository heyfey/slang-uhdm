// pass 797: an interface-local struct localparam read by member, two interface instances
interface ifc;
  typedef struct packed { logic [7:0] x; logic [7:0] y; } it_t;
  localparam it_t I = '{x: 8'd1, y: 8'd2};
  logic [7:0] b_o;
  assign b_o = I.y;
endinterface
module dut (output logic [7:0] a, b);
  ifc u0 ();
  ifc u1 ();
  assign a = u0.b_o;
  assign b = u1.b_o;
endmodule
