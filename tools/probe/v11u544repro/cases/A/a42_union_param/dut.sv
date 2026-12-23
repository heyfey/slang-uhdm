module dut (output logic [7:0] o);
  typedef union packed {logic [7:0] a; logic [1:0][3:0] b;} un_t;
  typedef un_t arr_t [3];
  localparam un_t UP = 8'h12;
  localparam int Q = 3;
  arr_t a;
  assign a = '{UP, Q, Q};
  assign o = a[1];
endmodule
