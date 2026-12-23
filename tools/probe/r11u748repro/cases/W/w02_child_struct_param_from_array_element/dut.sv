package p;
  typedef enum logic [1:0] { Idle, Busy, Done } st_e;
  typedef struct packed {
    st_e        st;
    logic [7:0] base;
    logic [7:0] len;
  } cfg_t;
  parameter cfg_t CfgDefault = '{st: Idle, base: 8'd0, len: 8'd1};
  parameter int NumCfg = 4;
  parameter cfg_t [NumCfg-1:0] Cfgs = '{
    '{st: Done, base: 8'd12, len: 8'd4},
    '{st: Busy, base: 8'd8,  len: 8'd4},
    '{st: Busy, base: 8'd4,  len: 8'd2},
    '{st: Idle, base: 8'd0,  len: 8'd4}
  };
endpackage
module child import p::*; #(
  parameter cfg_t Info = CfgDefault
) (
  input  logic [Info.len-1:0] d,
  output logic [Info.len-1:0] q
);
  assign q = (Info.st == Busy) ? d : '0;
endmodule
module mid import p::*; (
  input  logic [15:0] d,
  output logic [15:0] q
);
  for (genvar k = 0; k < NumCfg; k++) begin : g
    if (Cfgs[k].st != Idle) begin : g_on
      child #(.Info(Cfgs[k])) u (.d(d[Cfgs[k].base +: Cfgs[k].len]), .q(q[Cfgs[k].base +: Cfgs[k].len]));
    end else begin : g_off
      assign q[Cfgs[k].base +: Cfgs[k].len] = '0;
    end
  end
endmodule
module top (input logic [15:0] d, output logic [15:0] q0, output logic [15:0] q1, output logic [3:0] q2);
  import p::*;
  mid u0 (.d(d), .q(q0));
  mid u1 (.d(d), .q(q1));
  child #(.Info(Cfgs[3])) u2 (.d(d[3:0]), .q(q2));
endmodule
