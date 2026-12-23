typedef struct packed { logic [3:0] a; logic [3:0] b; } l2_t;
module dut (output logic [15:0] o);
  for (genvar g = 0; g < 2; g++) begin : gl
    assign o[8*g +: 8] = l2_t'{a: 4'd1, b: 4'd2};
  end
endmodule
