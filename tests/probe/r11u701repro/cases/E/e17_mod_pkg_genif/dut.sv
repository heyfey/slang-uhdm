package pk; typedef logic [3:0] T; endpackage
module top #(parameter bit E = 1) (output logic [3:0] y);
  import pk::*;
  if (E) begin : gi
    T t [2];
    assign y = t[0];
  end
endmodule
