package pack;
  typedef enum logic [1:0] { A, B } e_t;
  typedef e_t [0:4][0:1] f_t;
  localparam f_t P = '0;
endpackage
module dut(output logic [19:0] o);
  import pack::*;
  for (genvar i = 0; i < 3; i++) begin : g
    f_t x;
    assign x = P;
  end
  assign o = g[0].x;
endmodule
