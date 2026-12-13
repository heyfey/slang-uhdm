package p;
  typedef enum logic [1:0] {A, B, C} e_t;
  typedef e_t [0:2] arr_t;
  typedef e_t [2:0] darr_t;
endpackage
module sub #(parameter p::arr_t P = '{default: p::B}) (output logic [1:0] y);
  assign y = P[2];
endmodule
module dut #(parameter bit EN = 1) (output logic [1:0] y);
  if (EN) begin : g
    sub u (.y(y));
  end
endmodule
