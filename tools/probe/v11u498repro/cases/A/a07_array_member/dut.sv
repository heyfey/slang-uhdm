package ap;
  typedef struct packed { logic [3:0][7:0] lanes; logic [1:0] sel; } am_t;
  localparam am_t AM = '{lanes: 32'hDEADBEEF, sel: 2'd1};
endpackage
module top(output logic [31:0] y, output logic [7:0] z);
  assign y = ap::AM.lanes;
  assign z = ap::AM.lanes[2];
endmodule
