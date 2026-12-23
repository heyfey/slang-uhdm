module leaf #(parameter W = 2, parameter N = 2,
              parameter logic [W-1:0] T [0:N-1] = '{default: '0})
             (input logic [$clog2(N)-1:0] s, output logic [W-1:0] o);
  assign o = T[s];
endmodule
module wrap #(parameter W = 3, parameter logic [W-1:0] T [0:1] = '{3'h1, 3'h2})
             (input logic s, output logic [W-1:0] o, output logic [W-1:0] p);
  localparam logic [W-1:0] LT [0:1] = T;
  leaf #(.W(W), .T(T)) l0(.s(s), .o(o));
  leaf #(.W(W), .N(2), .T(LT)) l1(.s(s), .o(p));
endmodule
module top(input logic s, output logic [2:0] o0, output logic [2:0] p0,
           output logic [4:0] o1, output logic [4:0] p1, output logic [1:0] q [0:2]);
  wrap w0(.s(s), .o(o0), .p(p0));
  wrap #(.W(5), .T('{5'h11, 5'h0A})) w1(.s(s), .o(o1), .p(p1));
  for (genvar g = 0; g < 3; g++) begin : gl
    localparam logic [1:0] GT [0:1] = '{2'h1, 2'h2};
    leaf #(.T(GT)) l(.s(s), .o(q[g]));
  end
endmodule
