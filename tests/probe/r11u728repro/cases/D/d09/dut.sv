package p;
  typedef struct packed {
    logic [3:0][7:0] t;
    logic [15:0] b;
  } s_t;
  localparam s_t C = '{t: 32'hA53CF00F, b: 16'h00A5};
endpackage
module dut (input logic [7:0] v, input logic [3:0] j, output logic o);
  assign o = v[j[2:0]];
endmodule
