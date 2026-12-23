package pk;
  typedef struct packed { logic [7:0] x; logic [7:0] y; } cfg_t;
  typedef struct packed { logic [7:0] f; logic [7:0] g; } out_t;
  function automatic cfg_t mk(input logic [7:0] v);
    cfg_t r;
    r.x = v;
    r.y = ~v;
    return r;
  endfunction
endpackage
module leaf #(parameter pk::cfg_t CFG = pk::mk(8'h01)) (
  output pk::out_t o, output logic [3:0] ph, pl, output logic [7:0] q [2]);
  assign o.f = CFG.x;
  assign o.g = CFG.y;
  assign {ph, pl} = CFG.x;
  assign q[0] = CFG.x;
  assign q[1] = CFG.y;
endmodule
module mid #(parameter pk::cfg_t MCFG = pk::mk(8'h02)) (
  output pk::out_t o [3], output logic [7:0] oy);
  for (genvar i = 0; i < 3; i++) begin : g
    logic [3:0] ph, pl;
    logic [7:0] q [2];
    leaf #(.CFG(MCFG)) u (.o(o[i]), .ph(ph), .pl(pl), .q(q));
  end
  assign oy = MCFG.y;
endmodule
module top (output pk::out_t oa [3], output pk::out_t ob [3], output logic [7:0] ya, yb);
  mid ma (.o(oa), .oy(ya));
  mid #(.MCFG(pk::mk(8'h40))) mb (.o(ob), .oy(yb));
endmodule
