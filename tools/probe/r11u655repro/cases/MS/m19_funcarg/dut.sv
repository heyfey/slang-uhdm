package pk;
  typedef struct packed {
    logic [8:0] A;
    logic [4:0] B;
  } t_t;
  localparam t_t DEF = '{A: 9'h012, B: 5'h04};
endpackage
module dut import pk::*; (output logic o);
  localparam t_t LP = '{A: 9'h012, B: 5'h04};
  function automatic logic f(logic [7:LP.B] a);
    return a[7];
  endfunction
  assign o = f('0);
endmodule
