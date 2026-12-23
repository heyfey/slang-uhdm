package pack;
  typedef struct packed { logic [1:0] a; logic [1:0] b; } s_t;
  parameter bit [1:0] S = 2'd1;
  parameter s_t P = '{S, 2'd0};
endpackage
module sub(output logic [3:0] o);
  import pack::*;
  assign o = P;
endmodule
module dut(output logic [11:0] o);
  for (genvar i = 0; i < 3; i++) begin : g
    sub u(.o(o[i*4 +: 4]));
  end
endmodule
