package p;
  typedef enum logic [1:0] {A, B, C} e_t;
  typedef e_t [0:2] arr_t;
endpackage
module dut (output logic [1:0] y [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    localparam p::arr_t L = '{default: p::B, 1: p::C};
    assign y[i] = L[i];
  end
endmodule
