module dut (output logic [127:0] w);
  typedef struct packed {logic [3:0] x; logic [3:0] y;} s_t;
  localparam s_t A = '{x: 1, y: 2};
  assign w = {A.x, 1'b0};
endmodule
