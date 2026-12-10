interface ifc;
  logic [4:0] m;
  logic s;
endinterface
module mid #(parameter int W = 8) (ifc i, input logic [7:0] d, output logic [15:0] o);
  typedef struct packed { logic [W-1:0] a; logic [7:0] w; } r_t;
  r_t r;
  assign r = '{a: i.m, w: d};
  assign o = r;
endmodule
module dut (input logic [7:0] d, output logic [15:0] o);
  ifc i();
  mid u (.i(i), .d(d), .o(o));
endmodule
