module dut (output logic [7:0] o);
  typedef logic [1:0][3:0] pa_t;
  typedef pa_t arr_t [3];
  localparam pa_t LP = '{4'd1, 4'd2};
  arr_t a;
  assign a = '{LP, 8'd5, LP};
  assign o = a[1];
endmodule
