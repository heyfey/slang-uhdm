module dut (output logic [2:0][7:0] arr);
  typedef struct packed {logic [3:0] a, b;} st_t;
  localparam st_t SP = '{4'd1, 4'd2};
  assign arr = '{SP, 8'h3, 8'h4};
endmodule
