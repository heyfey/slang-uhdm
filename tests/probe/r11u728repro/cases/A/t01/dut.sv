package p;
  typedef struct packed {
    logic [3:0][7:0] Tab;
    bit   [15:0]     ReadOnly;
    int unsigned     N;
  } cfg_t;
  localparam cfg_t CFG = '{
    Tab:      {8'hA5, 8'h3C, 8'hF0, 8'h0F},
    ReadOnly: 16'b0000_0000_1010_0101,
    N:        8
  };
  function automatic cfg_t build(cfg_t c);
    build = c;
    build.ReadOnly = c.ReadOnly | 16'b0001_0000_0000_0000;
  endfunction
  localparam cfg_t CFG_FN = build(CFG);
endpackage
module dut #(parameter p::cfg_t CfgFn = p::CFG_FN) (output logic [15:0] o);
  assign o = CfgFn.ReadOnly;
endmodule
