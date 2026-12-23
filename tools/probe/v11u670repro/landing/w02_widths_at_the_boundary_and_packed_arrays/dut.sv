module top(output logic [63:0] a, output logic [62:0] b, output logic [79:0] c, output logic [79:0] d);
  logic [63:0] v = '{default: 1'b1};
  logic [62:0] w = '{default: 1'b1};
  logic [9:0][7:0] m = '{default: 8'hA5};
  logic signed [79:0] n = '{default: 1'b1};
  assign a = v;
  assign b = w;
  assign c = m;
  assign d = n;
endmodule
