interface inner;
  parameter int N = 4;
  logic [N-1:0] q;
endinterface

interface outer (inner t);
  localparam int W = $bits(logic [3:0]);
  logic [W-1:0] d;
endinterface

module m (outer o, output logic [3:0] y);
  logic [o.W-1:0] z;
  assign z = o.d;
  assign y = z;
endmodule

module top;
  inner i ();
  outer u (.t(i));
  logic [3:0] y;
  m x (.o(u), .y(y));
endmodule
