package p;
  typedef enum logic [1:0] {A, B, C} e_t;
  localparam int unsigned N = 3;
  typedef e_t [N-1:0] arr_t;
endpackage
module dut import p::*; #(parameter bit EN = 1) (input arr_t i, output logic [5:0] o);
  if (EN) begin : gi
    arr_t v;
    assign v = i;
    assign o = v;
  end else begin : ge
    assign o = i;
  end
endmodule
