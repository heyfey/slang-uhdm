package pk;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } in_t;
  parameter in_t PA [2] = '{'{a: 4'h1, b: 4'h2}, '{a: 4'h3, b: 4'h4}};
  parameter in_t P1 = '{a: 4'h9, b: 4'h8};
endpackage
module leaf #(parameter pk::in_t C [2] = '{'{a: 4'h0, b: 4'h0}, '{a: 4'hf, b: 4'hf}},
              parameter pk::in_t D = '{a: 4'h5, b: 4'h6}) (input logic i, output logic [7:0] o0, o1);
  assign o0 = C[i];
  assign o1 = D;
endmodule
module mid #(parameter pk::in_t M [2] = pk::PA) (input logic i, output logic [7:0] o0, o1);
  leaf #(.C(M)) u (i, o0, o1);
endmodule
module dut import pk::*; (input logic i, output logic [7:0] o [14]);
  localparam in_t LOC [2] = '{'{a: 4'ha, b: 4'hb}, '{a: 4'hc, b: 4'hd}};
  leaf u0 (i, o[0], o[1]);
  leaf #(.C(PA)) u1 (i, o[2], o[3]);
  leaf #(.C('{'{a: 4'h1, b: 4'h1}, '{a: 4'h2, b: 4'h2}}), .D('{a: 4'h3, b: 4'h3})) u2 (i, o[4], o[5]);
  leaf #(.C(LOC), .D(P1)) u3 (i, o[6], o[7]);
  mid u4 (i, o[8], o[9]);
  mid #(.M(LOC)) u5 (i, o[10], o[11]);
  for (genvar k = 0; k < 1; k++) begin : g
    localparam in_t GL [2] = '{'{a: 4'h1, b: 4'h0}, '{a: 4'h0, b: 4'h1}};
    leaf #(.C(GL)) u (i, o[12], o[13]);
  end
endmodule
module top (input logic i, output logic [7:0] a [14], output logic [7:0] b [14]);
  dut x0 (i, a);
  dut x1 (~i, b);
endmodule
