module m (output logic [63:0] o);
  typedef union packed { logic [7:0] value; } u_t;
  wire [7:0] a = 8'hAC;
  assign o = u_t'(a);
endmodule
module dut (output logic [63:0] o [2]);
  for (genvar i = 0; i < 2; i++) begin : g
    m u (.o(o[i]));
  end
endmodule
