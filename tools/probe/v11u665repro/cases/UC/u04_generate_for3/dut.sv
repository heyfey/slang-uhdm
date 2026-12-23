module dut (input logic [7:0] i, output logic [7:0] o [3]);
  typedef union packed { logic [7:0] v; logic signed [7:0] s; } u_t;
  for (genvar g = 0; g < 3; g++) begin : gl
    u_t x;
    assign x = u_t'(i + 'd1);
    assign o[g] = x.v;
  end
endmodule
