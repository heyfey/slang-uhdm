package p;
  typedef enum logic [1:0] {A, B, C} e_t;
  localparam int unsigned N = 'b11;
  typedef e_t [N-'b1:0] arr_t;
endpackage
module dut import p::*; (input arr_t i, output logic [5:0] o);
  for (genvar g = 0; g < 3; g++) begin : gf
    arr_t v;
    assign v = i;
  end
  assign o = gf[2].v;
endmodule
