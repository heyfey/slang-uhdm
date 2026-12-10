package p;
  typedef struct packed {logic [1:0] a;} e_t;
  localparam int unsigned N = 3;
  typedef e_t [N-1:0] arr_t;
endpackage
module dut import p::*; (input arr_t i, output logic [5:0] o);
  for (genvar g = 0; g < 3; g++) begin : gf
    arr_t v;
    assign v = i;
  end
  assign o = gf[1].v;
endmodule
