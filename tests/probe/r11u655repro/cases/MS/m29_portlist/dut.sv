package pk;
  typedef struct packed {
    logic [8:0] A;
    logic [4:0] B;
  } t_t;
  localparam t_t DEF = '{A: 9'h012, B: 5'h04};
endpackage
module sub import pk::*; #(parameter t_t pt = DEF) (input logic [7:pt.B] a, output logic o);
  assign o = a[7];
endmodule
module dut import pk::*; (input logic [7:4] a, output logic o);
  sub u (.a(a), .o(o));
endmodule
