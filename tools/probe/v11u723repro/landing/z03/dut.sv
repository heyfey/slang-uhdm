package p;
  typedef struct packed { logic a; logic [2:0] off; } info_t;
  typedef union packed { logic [3:0] w; logic [1:0][1:0] h; } un_t;
  typedef info_t [1:0] named_t;
endpackage
module ch #(parameter p::info_t [1:0] CP = '{'{a: 1'b0, off: 3'd0}, '{a: 1'b1, off: 3'd7}}) (input logic s, output logic [3:0] o);
  assign o = CP[s];
endmodule
module mid import p::*; #(
  parameter info_t [1:0] HP = '{'{a: 1'b1, off: 3'd3}, '{a: 1'b0, off: 3'd2}},
  parameter p::info_t [1:0] QP = '{'{1'b1, 3'd1}, '{1'b0, 3'd4}},
  parameter un_t [1:0] UP = '{4'h9, 4'h6},
  parameter named_t NP = '{'{a: 1'b1, off: 3'd5}, '{a: 1'b1, off: 3'd6}},
  parameter logic [1:0][3:0] LP = '{4'h1, 4'h2}
) (input logic s, output logic [3:0] o [8]);
  localparam info_t [1:0] BL = '{default: 1'b1};
  localparam info_t [2:1] OFS = '{2: '{a: 1'b0, off: 3'd1}, 1: '{a: 1'b1, off: 3'd2}};
  localparam info_t [1:0] RLY = HP;
  assign o[0] = HP[s];
  assign o[1] = QP[s];
  assign o[2] = UP[s];
  assign o[3] = NP[s];
  assign o[4] = LP[s];
  assign o[5] = BL[s] ^ OFS[s + 1] ^ RLY[s];
  ch c0 (.s(s), .o(o[6]));
  ch #(.CP(HP)) c1 (.s(s), .o(o[7]));
  if (HP[1].a) begin : g
    localparam info_t [1:0] GP = '{'{a: 1'b0, off: 3'd3}, '{a: 1'b0, off: 3'd4}};
    logic [3:0] gv;
    assign gv = GP[s];
  end
endmodule
module top (input logic s, output logic [3:0] o0 [8], o1 [8], o2 [8]);
  mid m0 (.s(s), .o(o0));
  mid #(.HP('{'{a: 1'b1, off: 3'd0}, '{a: 1'b1, off: 3'd1}}), .UP(8'h5A)) m1 (.s(s), .o(o1));
  mid #(.QP(8'hC3), .LP(8'h3C)) m2 (.s(s), .o(o2));
endmodule
