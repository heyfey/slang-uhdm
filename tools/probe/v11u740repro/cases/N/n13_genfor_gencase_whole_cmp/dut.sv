package p;
  parameter logic [4:0] D = 5'd3;
  typedef struct packed { logic [4:0] f; logic g; } s_t;
  parameter s_t A [2] = '{ '{f: D, g: 1'b0}, '{f: D, g: 1'b1} };
endpackage
module sub import p::*; (input logic [1:0] i, output logic [1:0] o);
  localparam s_t C = '{f: 5'd3, g: 1'b0};
  for (genvar k = 0; k < 2; k++) begin : gf
    case (C == A[0])
      1'b1: begin : g
        assign o[k] = i[k];
      end
      default: begin : h
        assign o[k] = ~i[k];
      end
    endcase
  end
endmodule
module dut (input logic [1:0] i, output logic [1:0] o);
  sub u (.i, .o);
endmodule
