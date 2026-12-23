module dut #(parameter int W = 1) (output logic [11:0] o);
  typedef struct packed { logic [7:0] a; logic [3:0] b; } s_t;
  localparam logic [7:0] K = 8'hA5;
  localparam s_t X = '{a: K, b: 4'h3};
  assign o = X;
endmodule
