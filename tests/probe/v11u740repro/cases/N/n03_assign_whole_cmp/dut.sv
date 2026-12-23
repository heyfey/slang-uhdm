package p;
  parameter logic [4:0] D = 5'd3;
  typedef struct packed { logic [4:0] f; logic g; } s_t;
  parameter s_t A [2] = '{ '{f: D, g: 1'b0}, '{f: D, g: 1'b1} };
endpackage
module sub import p::*; (input logic i, output logic o);
  localparam s_t C = '{f: 5'd3, g: 1'b0};
  assign o = (C == A[0]) ? i : ~i;
endmodule
module dut (input logic i, output logic o);
  sub u (.i, .o);
endmodule
