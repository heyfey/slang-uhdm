typedef enum logic [1:0] {A0, A1} e_t;
module child #(parameter type T = e_t) ();
  T s;
endmodule
module top;
  for (genvar g = 0; g < 2; g++) begin : gb
    child c ();
  end
endmodule
