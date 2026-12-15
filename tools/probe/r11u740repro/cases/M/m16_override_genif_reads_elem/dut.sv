package p;
  parameter logic [4:0] D = 5'd3;
  parameter int U = 7;
  typedef enum logic [1:0] {E0, E1} e_t;
  parameter e_t EP = E1;
  typedef struct packed { logic [4:0] f; logic g; } s_t;
  parameter s_t A [2] = '{ '{f: D, g: 1'b0}, '{f: 5'd1, g: 1'b1} };
endpackage
module sub import p::*; #(parameter int W = 2) (input logic i, output logic o);
  if (A[0].g == 1'b0) begin : g
    assign o = i;
  end
endmodule
module dut (input logic i, output logic o);
  sub #(.W(3)) u (.i, .o);
endmodule
