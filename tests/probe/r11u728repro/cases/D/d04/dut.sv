package p;
  typedef struct packed {
    logic [3:0][7:0] t;
    logic [15:0] b;
  } s_t;
  localparam s_t C = '{t: 32'hA53CF00F, b: 16'h00A5};
endpackage
module dut (input p::s_t s, input logic [1:0] i, input logic [3:0] j, output logic o);
  assign o = s.t[i][j[2:0]];
endmodule
