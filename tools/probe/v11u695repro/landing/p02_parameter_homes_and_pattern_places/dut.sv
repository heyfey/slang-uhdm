package pk;
  typedef struct packed { logic a; logic [1:0] b; } pc_t;
  localparam pc_t PD = '{a: 1'b1, b: 2'd1};
endpackage
module leaf #(parameter pk::pc_t MP = '{a: 1'b0, b: 2'd3}) (output logic [2:0] o [8]);
  typedef struct packed { logic a; logic [1:0] b; } ctrl_t;
  typedef struct { logic a; logic [1:0] b; } un_t;
  localparam ctrl_t D = '{a: 1'b1, b: 2'd2};
  localparam un_t UD = '{a: 1'b1, b: 2'd2};
  pk::pc_t x0 [2];
  pk::pc_t x1 [2];
  pk::pc_t x2 [2];
  ctrl_t x3 [2] = '{default: D};
  ctrl_t x4 [2][2];
  ctrl_t x5 [2];
  ctrl_t x6 [2];
  un_t x7 [2];
  always_comb x0 = '{default: MP};
  always_comb x1 = '{default: pk::PD};
  assign x2 = '{default: pk::pc_t'(D)};
  always_comb x4 = '{'{default: D}, '{default: D}};
  always_comb x5 = '{default: ctrl_t'{a: D.a, b: D.b}};
  function automatic ctrl_t f();
    ctrl_t t [2];
    t = '{default: D};
    return t[1];
  endfunction
  always_comb x7 = '{default: UD};
  for (genvar g = 0; g < 2; g++) begin : gb
    ctrl_t y [2];
    always_comb y = '{default: D};
    assign x6[g] = y[g];
  end
  assign o[0] = x0[1];
  assign o[1] = x1[0];
  assign o[2] = x2[1];
  assign o[3] = x3[0];
  assign o[4] = x4[1][0];
  assign o[5] = x5[1] ^ f();
  assign o[6] = x6[0] ^ x6[1];
  assign o[7] = {x7[1].a, x7[1].b};
endmodule
module top (output logic [2:0] o [8], output logic [2:0] p [8]);
  leaf l0 (o);
  leaf #(.MP('{a: 1'b1, b: 2'd0})) l1 (p);
endmodule
