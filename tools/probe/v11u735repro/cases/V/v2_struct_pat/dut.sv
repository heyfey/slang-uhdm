package pd;
  typedef struct packed { logic m; logic [31:0] pre; logic [1:0] mode; } cfg_t;
  typedef union packed { logic [34:0] raw; cfg_t c; } u_t;
  parameter cfg_t C0 = '{m: 1'b1, pre: 32'h7, mode: 2'd2};
  parameter cfg_t S1 = '{m: 1'b0, pre: 32'h5, mode: 2'd1};
endpackage
module m #(parameter pd::cfg_t X [1] = '{pd::S1}) (output logic [34:0] o);
  assign o = X[0];
endmodule
module dut (output logic [34:0] o);
  m u (.o(o));
endmodule
