module dut (input logic i, output logic [7:0] y);
  typedef union packed { logic [7:0] a; logic [7:0] b; } u_t;
  localparam u_t TBU [2] = '{0: 8'd3, 1: 8'd4};
  assign y = TBU[i].a;
endmodule
