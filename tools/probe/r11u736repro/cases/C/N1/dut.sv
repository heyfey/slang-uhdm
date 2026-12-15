module mm (output logic o);
  parameter int MBW = 2;
  parameter bit [MBW-1:0] MV = 1;
  typedef struct packed { logic [1:0] a; logic [1:0] b; } s_t;
  localparam s_t R = '{ a: MV, b: 2'd0 };
  assign o = R[0];
endmodule
module top(output logic o);
  mm u(.o(o));
endmodule
