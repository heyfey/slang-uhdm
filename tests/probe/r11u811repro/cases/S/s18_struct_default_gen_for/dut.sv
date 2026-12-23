module dut(output logic [7:0] o);
  typedef struct packed { logic [7:0] a; logic [3:0] b; } s_t;
  localparam s_t DEF = '{a: 8'hA5, b: 4'h3};
  localparam s_t TBL [3] = '{default: DEF};
  for (genvar g = 0; g < 3; g++) begin : gl
    logic [7:0] w;
    assign w = DEF.a;
  end
  assign o = gl[0].w;
endmodule
