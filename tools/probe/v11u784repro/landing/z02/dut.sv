interface ifc (input logic [3:0] m [5]);
  wire [7:0] h = $high(m);
  wire [7:0] l = $low(m);
endinterface
module leaf (input logic [7:0] d [4], input logic [3:0] r [7:2], input logic [3:0] u [1:6],
             input logic [1:0] t [3][2], output logic [7:0] o);
  logic [7:0] v [6];
  wire [7:0] n [0:2];
  wire [7:0] w0 = $high(d);
  wire [7:0] w1 = $low(d);
  wire [7:0] w2 = $left(r);
  wire [7:0] w3 = $right(r);
  wire [7:0] w4 = $high(u);
  wire [7:0] w5 = $left(u);
  wire [7:0] w6 = $high(t);
  wire [7:0] w7 = $high(v) + $low(v);
  wire [7:0] w8 = $right(n);
  wire [7:0] w9 = $size(d);
  wire [7:0] wa = $high(d, 1);
  wire [7:0] wb = $high(d[0]);
  wire [7:0] wc;
  assign wc = $high(d);
  assign o = w0 ^ w1 ^ w2 ^ w3 ^ w4 ^ w5 ^ w6 ^ w7 ^ w8 ^ w9 ^ wa ^ wb ^ wc;
endmodule
module top (input logic [7:0] d [4], input logic [3:0] r [7:2], input logic [3:0] u [1:6],
            input logic [1:0] t [3][2], input logic [3:0] m [5], output logic [7:0] o [2]);
  ifc i0 (.m(m));
  for (genvar g = 0; g < 2; g++) begin : gl
    leaf u0 (.d(d), .r(r), .u(u), .t(t), .o(o[g]));
  end
endmodule
