module dut (output logic [2:0][7:0] arr);
  typedef struct packed {logic [3:0] a, b;} st_t;
  localparam st_t SP = '{4'd1, 4'd2};
  localparam int Q = 3;
  assign arr = '{SP, Q, Q + 1};
endmodule
