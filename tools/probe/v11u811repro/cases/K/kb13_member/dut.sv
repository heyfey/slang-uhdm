module dut(output logic [7:0] o);
  typedef struct packed { logic [7:0] a; logic [3:0] b; } s_t;
  localparam s_t X = '{a: 8'h5A, b: 4'h3};
  localparam logic [7:0] T [3] = '{default: X.a};
  assign o = T[1];
endmodule
