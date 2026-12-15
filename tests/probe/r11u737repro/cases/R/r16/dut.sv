package p;
  localparam int unsigned N = 4;
  localparam int unsigned M = 2;
  typedef logic [N-1:0][M-1:0][7:0] t_t;
  typedef struct packed {
    t_t A;
    logic [7:0] B;
  } s_t;
endpackage
module sub (input p::s_t i, output logic [7:0] o);
  assign o = i.B;
endmodule
module dut (input p::s_t i, output logic [7:0] o1, output logic [7:0] o2);
  for (genvar g = 0; g < 2; g++) begin : gb
    logic [7:0] w;
    sub u (.i(i), .o(w));
  end
  assign o1 = gb[0].w;
  assign o2 = gb[1].w;
endmodule
