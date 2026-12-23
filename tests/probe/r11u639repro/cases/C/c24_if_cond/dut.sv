typedef struct packed { logic [3:0] a; logic [3:0] b; } l2_t;
module dut (input l2_t s, output logic o);
  always_comb begin
    if (s == l2_t'{a: 4'd1, default: '0}) o = 1'b1;
    else o = 1'b0;
  end
endmodule
