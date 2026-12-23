module dut(output logic [7:0] o);
  typedef struct packed { logic [7:0] a; logic [3:0] b; } s_t;
  localparam s_t DEF = '{a: 8'hA5, b: 4'h3};
  if (1) begin : g
    localparam s_t TBL [3] = '{default: DEF};
  end
  assign o = DEF.a;
endmodule
