module top(output logic [99:0] a, output logic [64:0] b, output logic [127:0] c, output logic [71:0] d);
  typedef struct packed { logic [39:0] hi; logic [39:0] lo; } s_t;
  logic [99:0] v = '{default: 1'b1};
  logic [64:0] w = '{default: 1'b0};
  logic [127:0] x = '{default: 1'b1};
  localparam logic [71:0] P = '{default: 1'b0};
  s_t s = '{default: 1'b1};
  assign a = v;
  assign b = w;
  assign c = x ^ {48'd0, s};
  assign d = P;
endmodule
