package pk;
  typedef struct packed {
    logic [8:0] A;
    logic [4:0] B;
  } t_t;
  localparam t_t DEF = '{A: 9'h012, B: 5'h04};
endpackage
module dut import pk::*; #(parameter t_t pt = DEF) (output logic o);
  logic [7:pt.B] w;
  assign w = '0;
  assign o = w[7];
endmodule
