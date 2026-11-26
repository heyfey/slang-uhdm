module dut (output logic [7:0] o);
  typedef struct packed {logic [3:0] a, b;} st_t;
  typedef st_t arr_t [3];
  localparam st_t SP = '{4'd1, 4'd2};
  arr_t a;
  assign a = '{SP, 8'd5, SP};
  assign o = a[1];
endmodule
