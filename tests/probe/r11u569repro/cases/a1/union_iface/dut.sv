interface bus #(parameter int W = 8);
  typedef union packed { logic [W-1:0] a; logic [W-1:0] b; } u_t;
  u_t x;
endinterface
module dut (output logic [31:0] o);
  bus #(.W(4)) b();
  assign o = b.x;
endmodule
