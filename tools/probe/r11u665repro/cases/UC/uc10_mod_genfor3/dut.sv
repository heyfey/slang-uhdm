module dut (output logic [63:0] o [3]);
  typedef union packed { logic [7:0] value; } u_t;
  wire [7:0] a = 8'hAC;
  for (genvar i = 0; i < 3; i++) begin : g
    assign o[i] = u_t'(a + 8'(i));
  end
endmodule
