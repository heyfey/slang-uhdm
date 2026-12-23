module dut (input logic i, output logic [7:0] y);
  typedef union packed { logic [7:0] a; logic [7:0] b; } u_t;
  localparam u_t [1:0] PKD = '{8'd9, 8'd11};
  assign y = PKD[i].a;
endmodule
