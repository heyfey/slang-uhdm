package pk;
  typedef struct packed {
    logic [8:0] A;
    logic [4:0] B;
  } t_t;
  localparam t_t DEF = '{A: 9'h012, B: 5'h04};
endpackage
module dut (output logic o);
  typedef struct { logic [8:0] A; logic [4:0] B; } u_t;
  localparam u_t LP = '{A: 9'h012, B: 5'h04};
  logic [7:LP.B] x;
  assign o = x[7];
endmodule
