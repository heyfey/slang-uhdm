package pk;
  typedef struct packed {
    logic [8:0] A;
    logic [4:0] B;
  } t_t;
  localparam t_t DEF = '{A: 9'h012, B: 5'h04};
endpackage
module dut #(parameter pk::t_t pt = pk::DEF) (output logic o);
  logic [7:pt.B] x;
  assign o = x[7];
endmodule
