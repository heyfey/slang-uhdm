package pc;
  typedef struct packed { logic [3:0][7:0] Tab; bit [15:0] RO; logic [1:0][1:0][3:0] Cube; } cfg_t;
  localparam cfg_t C = '{Tab: {8'hA5, 8'h3C, 8'hF0, 8'h0F}, RO: 16'h00A5, Cube: 16'h1234};
  function automatic cfg_t bld(cfg_t c);
    bld = c;
    bld.RO = c.RO | 16'h1000;
  endfunction
  localparam cfg_t CF = bld(C);
endpackage
module hp #(parameter pc::cfg_t K = pc::CF)
  (input logic [7:0] s, input logic [1:0] r, input logic [3:0] v [2], output logic [15:0] o, output logic q);
  assign o[0] = K.RO[s[3:0]];
  assign o[1] = K.RO[s[4]];
  assign o[2] = K.RO[s[2 +: 4]];
  assign o[3] = K.RO[s[3:2] + r];
  assign o[4] = K.RO[s[3:2] + s[1:0]];
  assign o[5] = K.Tab[r][s[2:0]];
  assign o[6] = K.Tab[s[1:0]][r];
  assign o[7] = K.Tab[s[1:0]][s[4:2]];
  assign o[8] = K.RO[v[1]];
  assign o[9] = K.RO[v[0][2:0]];
  assign o[10] = K.Cube[r][s[0]][s[2:1]];
  assign o[11] = K.RO[{s[1], r}];
  assign o[12] = K.RO[s[3:0] - 4'd1];
  assign o[13] = K.RO[~s[3:0]];
  assign o[14] = K.Tab[r[0]][s[7:5]];
  assign o[15] = K.RO[s[3:0]] & K.RO[s[7:4]];
  always_comb q = K.RO[s[3:0]];
endmodule
module top (input logic [7:0] s, input logic [1:0] r, input logic [3:0] v [2], output logic [15:0] o, o2, output logic q, q2);
  hp a (.s(s), .r(r), .v(v), .o(o), .q(q));
  hp #(.K(pc::C)) b (.s(s), .r(r), .v(v), .o(o2), .q(q2));
endmodule
