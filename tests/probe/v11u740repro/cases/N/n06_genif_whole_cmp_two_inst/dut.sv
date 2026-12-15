package p;
  parameter logic [4:0] D = 5'd3;
  typedef struct packed { logic [4:0] f; logic g; } s_t;
  parameter s_t A [2] = '{ '{f: D, g: 1'b0}, '{f: D, g: 1'b1} };
endpackage
module sub import p::*; (input logic i, output logic o);
  localparam s_t C = '{f: 5'd3, g: 1'b0};
  if (C == A[0]) begin : g
    assign o = i;
  end else begin : h
    assign o = ~i;
  end
endmodule
module dut (input logic i, output logic o, output logic q);
  sub u (.i, .o);
  sub v (.i, .o(q));
endmodule
