package p;
  typedef enum logic [1:0] {A, B, C} e_t;
  typedef e_t [0:2] arr_t;
endpackage
module dut #(parameter bit EN = 1) (output logic [1:0] y);
  if (EN) begin : g
    localparam p::arr_t L = '{p::C, p::B, p::A};
    assign y = L[2];
  end
endmodule
